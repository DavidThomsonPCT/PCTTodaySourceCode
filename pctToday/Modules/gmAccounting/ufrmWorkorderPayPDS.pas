unit ufrmWorkorderPayPDS;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, ToolWin, dxSkinsCore, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit, StdCtrls,
  cxCheckBox, cxCurrencyEdit, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  Data.DB, Data.Win.ADODB, Vcl.AppEvnts, System.Actions, Vcl.ActnList,
  System.StrUtils, System.UITypes, cxLabel, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxMemo, dxUIAClasses,
  udmAccounting;

type
  TfrmWorkorderPayPDS = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    lblInCollections: TLabel;
    edtPaidDate: TcxDBDateEdit;
    Label1: TLabel;
    edtMiscChargeSent: TcxDBDateEdit;
    Label7: TLabel;
    edtBuilderPO: TcxDBTextEdit;
    Label6: TLabel;
    edtInvoiceNumber: TcxDBTextEdit;
    spSendSQLEmail: TADOStoredProc;
    datWorkorder: TADODataSet;
    dsWorkorder: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlWOInfo: TJvCaptionPanel;
    qryWOInfo: TADODataSet;
    dsWOInfo: TDataSource;
    cxLabel1: TcxLabel;
    edtWONum: TcxDBTextEdit;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    edtMiscChargeSentBy: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    edtPaidBy: TcxDBTextEdit;
    pnlPurchaseOrders: TJvCaptionPanel;
    qryPODetails: TADODataSet;
    dsPODetails: TDataSource;
    grdPODetails: TcxGrid;
    tvPODetails: TcxGridDBTableView;
    tvPODetailsJobID: TcxGridDBColumn;
    tvPODetailsPO_NUM: TcxGridDBColumn;
    tvPODetailsJobNumPart: TcxGridDBColumn;
    tvPODetailsDate_Issued: TcxGridDBColumn;
    tvPODetailsShippedDate: TcxGridDBColumn;
    tvPODetailsInstallCompleted: TcxGridDBColumn;
    tvPODetailsCostDate: TcxGridDBColumn;
    tvPODetailsAccruedPeriodShipped: TcxGridDBColumn;
    tvPODetailsAccruedPeriodInstalled: TcxGridDBColumn;
    tvPODetailsPOType: TcxGridDBColumn;
    tvPODetailsAmount: TcxGridDBColumn;
    tvPODetailsWOID: TcxGridDBColumn;
    tvPODetailsWOPO: TcxGridDBColumn;
    lvPODetails: TcxGridLevel;
    Label2: TLabel;
    mPaymentNotes: TcxDBMemo;
    qryRecipients: TADODataSet;
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtMiscChargeSentPropertiesCloseUp(Sender: TObject);
    procedure edtPaidDatePropertiesCloseUp(Sender: TObject);
  private
    FWONum: integer;
    FRegion: String;
    FUserID: String;
    FJobID: Integer;
    FProductLineID: Integer;
    FdmAccounting: TdmAccounting;
    { Private declarations }
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
  public
    { Public declarations }
    property WONum: integer read FWONum write FWONum;
    property Region: String read FRegion write FRegion;
    property UserID: String read FUserID write FUserID;
    property JobID: Integer read FJobID write FJobID;
    property ProductLineID: Integer read FProductLineID write FProductLineID;
    property dmAccounting: TdmAccounting read FdmAccounting write FdmAccounting;
  end;

var
  frmWorkorderPayPDS: TfrmWorkorderPayPDS;

implementation

uses ufrmAccounting, ugasBinder, udmGasBinder;

{$R *.dfm}

procedure TfrmWorkorderPayPDS.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datWorkorder.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datWorkorder.Post
    else
      datWorkorder.Cancel;
  end;
end;

procedure TfrmWorkorderPayPDS.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  qryWOInfo.Close;
  qryWOInfo.Parameters.ParamByName('WONum').Value := FWONum;
  qryWOInfo.Open;

  qryPODetails.Close;
  qryPODetails.Parameters.ParamByName('JobID').Value := FJobID;
  qryPODetails.Parameters.ParamByName('ProductLineID').Value := FProductLineID;
  qryPODetails.Open;

  datWorkorder.Close;
  datWorkorder.Parameters.ParamByName('WOID').Value := FWONum;
  datWorkorder.Open;
end;

procedure TfrmWorkorderPayPDS.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmWorkorderPayPDS.acCancelExecute(Sender: TObject);
begin
  inherited;
  datWorkorder.Cancel;
end;

procedure TfrmWorkorderPayPDS.acSaveExecute(Sender: TObject);
var
  sRecipients: String;
  slBody, slAttachments: TStringList;
  sSubject: String;
  tmpwoRegion: String;
begin
  inherited;
  if datWorkorder.State in [dsEdit, dsInsert] then datWorkorder.Post;
  Toolbar1.SetFocus;

  //SEND EMAIL TO CS REP IF PAYMENT RECEIVED
  if not(datWorkorder.FieldByName('PaidDate').IsNull) then
  begin
    slAttachments := TStringList.Create;
    sRecipients   := '';
    slBody        := TStringList.Create;
    sSubject      := 'Payment Received Notification for WO # ' + IntToStr(FWONum);

    if not(qryWoInfo.Active) then
    begin
      qryWOInfo.Close;
      qryWOInfo.Parameters.ParamByName('WONum').Value := FWONum;
      qryWOInfo.Open;
    end;

    qryRecipients.Close;
    qryRecipients.Parameters.ParamByName('SalesRep').Value := qryWOInfo.FieldByName('Sales_Initial').AsString;
    qryRecipients.Open;

    if qryRecipients.RecordCount = 0 then
    begin
      MessageDlg('There are no CS recipients for the Sales Rep.', mtInformation, [mbOK], 0);
    end
    else
    begin
      while not qryRecipients.eof do
      begin
        sRecipients := sRecipients + qryRecipients.FieldByName('email').AsString+';';
        qryRecipients.Next;
      end;
      qryRecipients.Close;

      // body
      with slBody do
      begin
        Add('Automated System Message: Precision Cabinets<br>');
        Add('<br>');
        Add('Payment has been received for WO # ' + IntToStr(FWONum) + ' <br>');
        Add('<br>');
        Add('<br>');
      end;  // with Body

      if ContainsText(dmGasBinder.sServer,'SQLPROD') then
      begin
        SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);  // send email
      end;

      MessageDlg('Customer Service has been notified.', mtError, [mbOK], 0);
    end;

    Screen.cursor := crDefault;

    FreeAndNil(slBody);
    FreeAndNil(slAttachments);
  end;
end;

procedure TfrmWorkorderPayPDS.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datWorkorder.Active and (datWorkorder.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmWorkorderPayPDS.edtMiscChargeSentPropertiesCloseUp(
  Sender: TObject);
begin
  if datWorkorder.State in [dsEdit, dsInsert] then
  begin
    if Length(edtMiscChargeSent.Text) = 0 then
      datWorkorder.FieldByName('MiscChargeSentBy').Clear
    else
      datWorkorder.FieldByName('MiscChargeSentBy').AsString := FUserID;
  end;
end;

procedure TfrmWorkorderPayPDS.edtPaidDatePropertiesCloseUp(Sender: TObject);
begin
  if datWorkorder.State in [dsEdit, dsInsert] then
  begin
    if Length(edtPaidDate.Text) = 0 then
      datWorkorder.FieldByName('PaidBy').Clear
    else
      datWorkorder.FieldByName('PaidBy').AsString := FUserID;
  end;

end;

end.
