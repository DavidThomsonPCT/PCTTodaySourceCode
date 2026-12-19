unit ufrmContractorOpenClosedReasonDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes;

type
  TfrmContractorOpenClosedReasonDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datContractorOpenClosedReason: TADODataSet;
    dsContractorOpenClosedReason: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlReason: TJvCaptionPanel;
    edtDescription: TcxDBTextEdit;
    mRequirement: TcxDBMemo;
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
    mExamples: TcxDBMemo;
    Label6: TLabel;
    cbStatus: TcxDBComboBox;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtClosedDatePropertiesChange(Sender: TObject);
    procedure datContractorOpenClosedReasonBeforePost(DataSet: TDataSet);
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
  frmContractorOpenClosedReasonDEF: TfrmContractorOpenClosedReasonDEF;

implementation

uses uGasBinder, udmContractorOpenClosedReason;

{$R *.dfm}

procedure TfrmContractorOpenClosedReasonDEF.acCancelExecute(Sender: TObject);
begin
  datContractorOpenClosedReason.Cancel;
end;

procedure TfrmContractorOpenClosedReasonDEF.acNewExecute(Sender: TObject);
begin
  if datContractorOpenClosedReason.State in [dsEdit, dsInsert] then datContractorOpenClosedReason.Post;
  datContractorOpenClosedReason.Insert;
  edtDescription.SetFocus;
end;

procedure TfrmContractorOpenClosedReasonDEF.acSaveExecute(Sender: TObject);
begin
  if datContractorOpenClosedReason.State in [dsEdit, dsInsert] then datContractorOpenClosedReason.Post;
end;

procedure TfrmContractorOpenClosedReasonDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datContractorOpenClosedReason.Active and (datContractorOpenClosedReason.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmContractorOpenClosedReasonDEF.datContractorOpenClosedReasonBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('ClosedDate').IsNull then
    DataSet.FieldByName('ClosedBy').Clear;
end;

procedure TfrmContractorOpenClosedReasonDEF.edtClosedDatePropertiesChange(
  Sender: TObject);
begin
  if Length(edtClosedDate.Text) = 0 then
    edtClosedBy.Clear
  else
    edtClosedBy.Text := FUserID;
end;

procedure TfrmContractorOpenClosedReasonDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datContractorOpenClosedReason.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datContractorOpenClosedReason.Post
    else
      datContractorOpenClosedReason.Cancel;
  end;
end;

procedure TfrmContractorOpenClosedReasonDEF.FormShow(Sender: TObject);
begin
  datContractorOpenClosedReason.Close;
  datContractorOpenClosedReason.Parameters.ParamByName('ID').Value := FID;
  datContractorOpenClosedReason.Open;

  if FID = 0 then datContractorOpenClosedReason.Insert;
end;

procedure TfrmContractorOpenClosedReasonDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmContractorOpenClosedReasonDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.



