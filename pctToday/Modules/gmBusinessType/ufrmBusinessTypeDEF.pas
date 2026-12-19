unit ufrmBusinessTypeDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, cxImageComboBox, dxUIAClasses;

type
  TfrmBusinessTypeDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datBusinessType: TADODataSet;
    dsBusinessType: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlReason: TJvCaptionPanel;
    edtDescription: TcxDBTextEdit;
    edtRequirement: TcxDBMemo;
    Label1: TLabel;
    Requirement: TLabel;
    pnlReasonClosed: TJvCaptionPanel;
    Label3: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    edtClosedDate: TcxDBDateEdit;
    edtClosedBy: TcxDBTextEdit;
    edtClosedReason: TcxDBMemo;
    Label4: TLabel;
    cbCalculateStatusStage: TcxDBImageComboBox;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtClosedDatePropertiesChange(Sender: TObject);
    procedure datBusinessTypeBeforePost(DataSet: TDataSet);
  private
    FID: integer;
    FUserID: String;
    procedure SetID(const Value: integer);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write SetID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmBusinessTypeDEF: TfrmBusinessTypeDEF;

implementation

uses udmBusinessType;

{$R *.dfm}

procedure TfrmBusinessTypeDEF.acCancelExecute(Sender: TObject);
begin
  datBusinessType.Cancel;
end;

procedure TfrmBusinessTypeDEF.acNewExecute(Sender: TObject);
begin
  if datBusinessType.State in [dsEdit, dsInsert] then datBusinessType.Post;
  datBusinessType.Insert;
  edtDescription.SetFocus;
end;

procedure TfrmBusinessTypeDEF.acSaveExecute(Sender: TObject);
begin
  if datBusinessType.State in [dsEdit, dsInsert] then datBusinessType.Post;
end;

procedure TfrmBusinessTypeDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datBusinessType.Active and (datBusinessType.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmBusinessTypeDEF.datBusinessTypeBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('ClosedDate').IsNull then
    DataSet.FieldByName('ClosedBy').Clear;
end;

procedure TfrmBusinessTypeDEF.edtClosedDatePropertiesChange(
  Sender: TObject);
begin
  if Length(edtClosedDate.Text) = 0 then
    edtClosedBy.Clear
  else
    edtClosedBy.Text := FUserID;
end;

procedure TfrmBusinessTypeDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datBusinessType.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datBusinessType.Post
    else
      datBusinessType.Cancel;
  end;
end;

procedure TfrmBusinessTypeDEF.FormShow(Sender: TObject);
begin
  datBusinessType.Close;
  datBusinessType.Parameters.ParamByName('ID').Value := FID;
  datBusinessType.Open;

  if FID = 0 then datBusinessType.Insert;
end;

procedure TfrmBusinessTypeDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmBusinessTypeDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.



