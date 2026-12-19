unit ufrmMissingInformation;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Data.DB,
  Data.Win.ADODB, Vcl.ComCtrls, Vcl.ToolWin, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxLabel,
  cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit, cxMemo, cxTextEdit,
  cxCheckBox;

type
  TfrmMissingInformation = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    ActionList1: TActionList;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    acSave: TAction;
    acCancel: TAction;
    datProductionData: TADODataSet;
    dsProductionData: TDataSource;
    edtMissingLoggedDate: TcxDBTextEdit;
    edtMissingCompleteBy: TcxDBTextEdit;
    mPOARComments: TcxDBMemo;
    edtMissingLoggedBy: TcxDBDateEdit;
    edtMissingCompleteDate: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxDBCheckBox1: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtMissingCompleteDatePropertiesChange(Sender: TObject);
    procedure datProductionDataBeforePost(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: string;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmMissingInformation: TfrmMissingInformation;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmMissingInformation.acCancelExecute(Sender: TObject);
begin
  datProductionData.Cancel;
end;

procedure TfrmMissingInformation.acSaveExecute(Sender: TObject);
begin
  if datProductionData.State in dsEditModes then datProductionData.Post;
end;

procedure TfrmMissingInformation.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datProductionData.Active and (datProductionData.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmMissingInformation.datProductionDataBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('MissingLoggedDate').IsNull) then
    DataSet.FieldByName('IgnoreSelectionHold').AsBoolean := True;
end;

procedure TfrmMissingInformation.edtMissingCompleteDatePropertiesChange(
  Sender: TObject);
begin
  if datProductionData.State in [dsEdit, dsInsert] then
  begin
    if Length(VarToStr(edtMissingCompleteDate.EditingValue)) <> 0 then
    begin
      edtMissingCompleteBy.Text := FUserID;
    end
    else
    begin
      edtMissingCompleteBy.Clear;
    end;
  end;
end;

procedure TfrmMissingInformation.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datProductionData.State in dsEditModes then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then datProductionData.Post;
  end;
end;

procedure TfrmMissingInformation.FormShow(Sender: TObject);
begin
  datProductionData.Close;
  datProductionData.Parameters.ParamByName('JobID').Value := FJobID;
  datProductionData.Open;

  if datProductionData.FieldByName('MissingLoggedDate').IsNull then
  begin
    datProductionData.Edit;
    datProductionData.FieldByName('MissingLoggedDate').AsDateTime := Now;
    datProductionData.FieldByName('MissingLoggedBy').AsString := FUserID;
  end;
end;

end.
