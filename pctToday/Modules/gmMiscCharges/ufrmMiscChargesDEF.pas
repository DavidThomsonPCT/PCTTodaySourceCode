unit ufrmMiscChargesDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxLabel, cxHyperLinkEdit, cxCurrencyEdit;

type
  TfrmMiscChargesDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsMiscCharge: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlMiscCharges: TJvCaptionPanel;
    datMiscCharge: TFDQuery;
    pnlJobInfo: TJvCaptionPanel;
    pnlRequestInfo: TJvCaptionPanel;
    pnlPriceApprovalInfo: TJvCaptionPanel;
    pnlWOInfo: TJvCaptionPanel;
    qryJobInfo: TFDQuery;
    qryRequestInfo: TFDQuery;
    qryWOInfo: TFDQuery;
    dsJobInfo: TDataSource;
    dsRequestInfo: TDataSource;
    dsWOInfo: TDataSource;
    lblContractor: TcxLabel;
    edtContractor: TcxDBTextEdit;
    lblSalesInitial: TcxLabel;
    edtSalesInitial: TcxDBTextEdit;
    lblStreetAddress: TcxLabel;
    edtStreetNum: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edtStreetName: TcxDBTextEdit;
    edtCity: TcxLabel;
    edtJobLocation: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edtJobName: TcxDBTextEdit;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    edtContactName: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    edtContactPhone: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    edtContactEmail: TcxDBTextEdit;
    cxLabel7: TcxLabel;
    edtSubmittedOn: TcxDBTextEdit;
    Label1: TLabel;
    edtRoomNumber: TcxDBTextEdit;
    Label2: TLabel;
    edtCabinetNumber: TcxDBTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    cbBillable: TcxDBComboBox;
    edtRequestedLogistics: TcxDBTextEdit;
    mObservation: TcxDBMemo;
    cxLabel8: TcxLabel;
    edtBillingTerms: TcxDBTextEdit;
    Label6: TLabel;
    edtAmount: TcxDBCurrencyEdit;
    edtRevisionNumber: TcxDBCurrencyEdit;
    Label7: TLabel;
    edtMiscChargeSendDate: TcxDBDateEdit;
    edtPriceApprovedDate: TcxDBDateEdit;
    edtWoLoginDate: TcxDBDateEdit;
    Label8: TLabel;
    Label9: TLabel;
    edtMiscChargeSendBy: TcxDBTextEdit;
    mNotes: TcxDBMemo;
    Label10: TLabel;
    Label11: TLabel;
    edtMiscChargeAttachment: TcxDBHyperLinkEdit;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    cxLabel11: TcxLabel;
    cxLabel12: TcxLabel;
    cxLabel13: TcxLabel;
    edtPriceApprovedBy: TcxDBTextEdit;
    cbPriceApprovedMethod: TcxDBComboBox;
    edtPriceApprovedAttachment: TcxDBHyperLinkEdit;
    edtPaymentReferenceNumber: TcxDBTextEdit;
    cxLabel14: TcxLabel;
    cxLabel15: TcxLabel;
    cxLabel16: TcxLabel;
    cxLabel17: TcxLabel;
    cxLabel18: TcxLabel;
    edtID: TcxDBTextEdit;
    edtWOLoginBy: TcxDBTextEdit;
    edtWOStage: TcxDBTextEdit;
    edtWOCompleteDate: TcxDBDateEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtClosedDatePropertiesChange(Sender: TObject);
    procedure datBeforePost(DataSet: TDataSet);
  private
    FID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmMiscChargesDEF: TfrmMiscChargesDEF;

implementation

uses udmMiscCharges;

{$R *.dfm}

procedure TfrmMiscChargesDEF.acCancelExecute(Sender: TObject);
begin
  datMiscCharge.Cancel;
end;

procedure TfrmMiscChargesDEF.acNewExecute(Sender: TObject);
begin
  if datMiscCharge.State in [dsEdit, dsInsert] then datMiscCharge.Post;
  datMiscCharge.Insert;
//  edtDescription.SetFocus;
end;

procedure TfrmMiscChargesDEF.acSaveExecute(Sender: TObject);
begin
  if datMiscCharge.State in [dsEdit, dsInsert] then datMiscCharge.Post;
end;

procedure TfrmMiscChargesDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datMiscCharge.Active and (datMiscCharge.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmMiscChargesDEF.datBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('ClosedDate').IsNull then
    DataSet.FieldByName('ClosedBy').Clear;
end;

procedure TfrmMiscChargesDEF.edtClosedDatePropertiesChange(
  Sender: TObject);
begin
//  if Length(edtDate.Text) = 0 then
//    edtClosedBy.Clear
//  else
//    edtClosedBy.Text := FUserID;
end;

procedure TfrmMiscChargesDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datMiscCharge.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datMiscCharge.Post
    else
      datMiscCharge.Cancel;
  end;
end;

procedure TfrmMiscChargesDEF.FormShow(Sender: TObject);
begin
  datMiscCharge.Close;
  datMiscCharge.ParamByName('ID').Value := FID;
  datMiscCharge.Open;

  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := datMiscCharge.FieldByName('JobID').AsInteger;
  qryJobInfo.Open;

  qryRequestInfo.Close;
  qryRequestInfo.ParamByName('RequestID').AsInteger := datMiscCharge.FieldByName('RequestID').AsInteger;
  qryRequestInfo.Open;

  qryWOInfo.Close;
  qryWOInfo.ParamByName('WOID').AsInteger := datMiscCharge.FieldByName('WOID').AsInteger;
  qryWOInfo.Open;
end;


end.


