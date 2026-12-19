unit ufrmRequestWorkOrderDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxGraphics,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxControls, cxContainer, cxEdit,
  cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel, ToolWin, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxDBEdit, StdCtrls, cxCalendar,
  cxMemo, cxListBox, JvDialogs, Buttons, StrUtils, ShellAPI, System.IOUtils,
  cxHyperLinkEdit, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  Data.Win.ADODB, System.UITypes, dxScrollbarAnnotations, Vcl.AppEvnts,
  System.Actions, Vcl.ActnList, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmRequestWorkOrderDEF = class(TForm)
    pnlJobInfo: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    lblContractor: TcxLabel;
    lblJobName: TcxLabel;
    pnlRequestforAction: TJvCaptionPanel;
    lblWhoRequested: TcxLabel;
    lblProblemArises: TcxLabel;
    edProblemArises: TcxDBDateEdit;
    lblJobDelay: TLabel;
    cbCauseJobDelay: TcxDBComboBox;
    Label4: TLabel;
    cbBillable: TcxDBComboBox;
    lblRequestCause: TLabel;
    cbRequestCause: TcxDBComboBox;
    lblDiscussed: TLabel;
    dbSolutionDiscussed: TcxDBDateEdit;
    lblCustApproved: TLabel;
    dbCustomerApproved: TcxDBDateEdit;
    Label6: TLabel;
    cbLogistics: TcxDBComboBox;
    cxLabel1: TcxLabel;
    edtWhoRequestedPhone: TcxDBTextEdit;
    pnlRequest: TJvCaptionPanel;
    Label5: TLabel;
    Label3: TLabel;
    cxLabel2: TcxLabel;
    edDiscoveredBy: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edReportedBy: TcxDBTextEdit;
    cbMainDept: TcxDBComboBox;
    memErrorComments: TcxDBMemo;
    Label1: TLabel;
    JvOpenDialog1: TJvOpenDialog;
    btnRFAadd: TBitBtn;
    btnRFAremove: TBitBtn;
    lbFileList: TListBox;
    JvCaptionPanel9: TJvCaptionPanel;
    hlRFAlink: TcxDBHyperLinkEdit;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    tvFollowUpsLogin_Date: TcxGridDBColumn;
    tvFollowUpsUser_Name: TcxGridDBColumn;
    tvFollowUpsContact: TcxGridDBColumn;
    tvFollowUpsComments: TcxGridDBColumn;
    tvFollowUpsFollowUp_Date: TcxGridDBColumn;
    lvFollowUps: TcxGridLevel;
    lblComments: TcxLabel;
    mComments: TcxDBMemo;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datWorkOrder: TFDQuery;
    dsWorkOrder: TDataSource;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtSalesInitial: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    datWOFollowUps: TFDQuery;
    dsWOFollowUps: TDataSource;
    qryRequest: TFDQuery;
    dsRequest: TDataSource;
    qryContacts: TFDQuery;
    dsContacts: TDataSource;
    cbWhoRequested: TcxDBLookupComboBox;
    qryPhone: TFDQuery;
    qryRegion: TFDQuery;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    qryRecipients: TFDQuery;
    spGetNextWONumber: TFDStoredProc;
    spSendSQLEmail: TFDStoredProc;
    updProcessed: TFDCommand;
    procedure FormShow(Sender: TObject);
    procedure cbRequestCauseExit(Sender: TObject);
    procedure mitmDeleteAttachmentClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvFollowUpsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datWorkOrderAfterPost(DataSet: TDataSet);
    procedure datWOFollowUpsNewRecord(DataSet: TDataSet);
    procedure cbWhoRequestedExit(Sender: TObject);
    procedure tvFollowUpsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure datWorkOrderBeforePost(DataSet: TDataSet);
  private
    FJobID, FWONum, FRequestID, FWOID: integer;
    FUserID, FRegion: String;
    { Private declarations }
    procedure SendSQLEmail(sRecipients: String; slBody, slAttachments: TStringList;
        sSubject: String);
    function GetNextWONumber: Integer;
    procedure EmailCS;
    function ExtractNumericChars(const s: String): integer;
    function GetRegion(const aUserID, aSalesRep: String): String;
  public
    { Public declarations }
    property RequestID: integer read FRequestID write FRequestID;
    property UserID: String read FUserID write FUserID;
    property WONum: integer read FWONum write FWONum;
  end;

var
  frmRequestWorkOrderDEF: TfrmRequestWorkOrderDEF;

implementation

uses udmRequestForAction, udmGasBinder, ufrmShowEmailInfo;

{$R *.dfm}

procedure TfrmRequestWorkOrderDEF.acCancelExecute(Sender: TObject);
begin
  datWorkOrder.Cancel;
  datWOFollowUps.Cancel;
end;

procedure TfrmRequestWorkOrderDEF.acSaveExecute(Sender: TObject);
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then datWorkOrder.Post;
  if datWOFollowUps.State in [dsEdit, dsInsert] then datWOFollowUps.Post;

  updProcessed.ParamByName('RequestID').AsInteger := FRequestID;
  updProcessed.ParamByName('UserID').AsString := FUserID;
  updProcessed.Execute();
end;

procedure TfrmRequestWorkOrderDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datWorkOrder.Active and (datWorkORder.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmRequestWorkOrderDEF.EmailCS;
var
  sRecipients: String;
  slBody, slAttachments : TStringList;
  sSubject: String;
begin
  Screen.Cursor := crSQLWait;

  sRecipients  := '';
  slBody        := TSTringList.Create;
  slAttachments := TSTringList.Create;
  sSubject      := 'New Request for Action for '''+edtJobNum.Text+''' '''+edtJobName.Text+''' - WO# '''+IntToStr(FWONum)+''' ' ;
  // Find email address of Sales Team
  qryRecipients.Close;
  qryRecipients.ParamByName('SalesRep').AsString := qryJobInfo.FieldByName('Sales_Initial').AsString;
  qryRecipients.ParamByName('Region').AsString := FRegion;
  qryRecipients.Open();
  while not qryRecipients.eof do
  begin
    sRecipients := sRecipients + qryRecipients.FieldByName('email').AsString+';';
    qryRecipients.Next;
  end;
  qryRecipients.Close;

  // body
  with slBody do
  begin
    Add('Request for Action submitted for:'+'<br>');
    Add('<br>');
    Add('               Job #: ' + qryJobInfo.FieldByName('JobNumPart').AsString+'<br>');
    Add('          Contractor: ' + edtContractor.Text+'<br>');
    Add('            Job Name: ' + edtJobName.Text+'<br>');
    Add('        Contact Name: ' + cbWhoRequested.Text+'<br>');
    Add('       Contact Phone: ' + edtWhoRequestedPhone.Text+'<br>');
    Add('<br>');
    Add('  Detail Description: ' + mComments.Lines.Text+'<br>');
    Add('            Billable: ' + cbBillable.Text+'<br>');
//    Add('                Type: ' + sType+'<br>');
    Add('              Room #:' + qryRequest.FieldByName('RoomNumber').AsString+'<br>');
    Add('           Cabinet #:' + qryRequest.FieldByName('CabinetNumber').AsString+'<br>');
    Add('<br>');
    Add('Will Cause Job Delay? ' + cbCauseJobDelay.Text+'<br>');
    Add('=========================================================================================================='+'<br>');
    Add('<br>');
    Add('Customer Service has been notified of your new Request for Action. '+'<br>');
    Add('<br>');
    Add('=========================================================================================================='+'<br>');
  end;  // with Body

  if ContainsText(dmGasBinder.sServer,'SQLPROD') then
  begin
    SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);
  end
  else
  begin
    frmShowEmailInfo := TfrmShowEmailInfo.Create(self);
    try
      frmShowEmailInfo.Recipients := sRecipients;
      frmShowEmailInfo.Subject := sSubject;
      frmShowEmailInfo.Body := slBody;
      frmShowEmailInfo.Attachments := slAttachments;
      frmShowEmailInfo.ShowModal;
    finally
      frmShowEmailInfo.Release;
    end;
  end;
  Screen.cursor := crDefault;
  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;


function TfrmRequestWorkOrderDEF.ExtractNumericChars(const s: String): integer;
var
  i: integer;
  r: String;
begin
  Result := -1;
  for i := 1 to length(s) do
  if CharInSet(s[i],['0'..'9']) then
  begin
    r := r+s[i]
  end;
  Result := StrToIntDef(r,-1);
end;

procedure TfrmRequestWorkOrderDEF.cbRequestCauseExit(Sender: TObject);
begin
  if ((cbRequestCause.Text = 'Company Error') OR (cbRequestCause.Text = 'Sales Giveaway')) then
  begin
    cbMainDept.Style.Color        := $00B3B3FF;
    edDiscoveredBy.Style.Color    := $00B3B3FF;
    edReportedBy.Style.Color      := $00B3B3FF;
    memErrorComments.Style.Color  := $00B3B3FF;
  end
  else
  begin
    cbMainDept.Style.Color        := clWindow;
    edDiscoveredBy.Style.Color    := clWhite;
    edReportedBy.Style.Color      := clWhite;
    memErrorComments.Style.Color  := clWindow;
  end;
end;

procedure TfrmRequestWorkOrderDEF.cbWhoRequestedExit(Sender: TObject);
begin
  qryPhone.Close;
  qryPhone.ParamByName('ContractorID').AsInteger := qryJobInfo.FieldByName('ContractorID').AsInteger;
  qryPhone.ParamByName('JobNumber').AsInteger := qryJobInfo.FieldByName('JobNum').AsInteger;
  qryPhone.ParamByName('Name').AsString := cbWhoRequested.Text;
  qryPhone.Open();
  if qryPhone.RecordCount = 1 then
  begin
    if qryPhone.FieldByName('PhoneNumeric').AsInteger <> ExtractNumericChars(datWorkOrder.FieldByName('ContactPhone').AsString) then
    begin
      if (MessageDlg('Request Phone is different from Contact Phone.'+#13+#10+'Use Contact Phone?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      if datWorkOrder.State in [dsEdit, dsInsert] then
        datWorkOrder.FieldByName('ContactPhone').AsString := qryPhone.FieldByName('Phone').AsString;
    end;
  end;
  qryPhone.Close;
end;

procedure TfrmRequestWorkOrderDEF.datWOFollowUpsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('WONum').AsInteger := FWONum;
  DataSet.FieldByName('WOID').AsInteger := FWOID;
  DataSet.FieldByName('JobID').AsString := qryJobInfo.FieldByName('JobNumPart').AsString;
  DataSet.FieldByName('LogInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
end;

procedure TfrmRequestWorkOrderDEF.datWorkOrderAfterPost(DataSet: TDataSet);
begin
  if FWOID = 0 then
  begin
    datWOFollowUps.Close;
    datWOFollowUps.ParamByName('WOID').AsInteger := FWOID;
    datWOFollowUps.Open();
    datWOFollowUps.FieldByName('JobID').AsString := qryJobInfo.FieldByName('JobNumPart').AsString;
    datWOFollowUps.FieldByName('LogInDate').AsDateTime := Now;
    datWOFollowUps.FieldByName('LoggedInBy').AsString := FUserID;
    datWOFollowUps.FieldByName('Contact').AsString := 'System';
    datWOFollowUps.FieldByName('Comment').AsString := 'New Request for Action. Followup as needed.';
    datWOFollowUps.FieldByName('NewWorkOrderDate').AsDateTime := Now;
    datWOFollowUps.FieldByName('wonum').AsInteger := FWONum;
    datWOFollowUps.Post;

    EmailCS;
  end;
  FWOID := DataSet.FieldByName('ID').AsInteger;
  datWOFollowUps.Close;
  datWOFollowUps.ParamByName('WOID').AsInteger := FWOID;
  datWOFollowUps.Open();
end;

procedure TfrmRequestWorkOrderDEF.datWorkOrderBeforePost(DataSet: TDataSet);
begin
  if ((DataSet.FieldByName('Request_Cause').AsString = 'Company Error') or
        (DataSet.FieldByName('Request_Cause').AsString = 'Sales Giveaway')) then
  begin
    if (DataSet.FieldByName('Error_MainDept').AsString = '') or
        (DataSet.FieldByName('Error_DiscoveredBy').AsString = '') or
          (DataSet.FieldByName('Error_ReportedBy').AsString = '') or
            (DataSet.FieldByName('Error_Comments').AsString = '') then
    begin
      MessageDlg('Please fill in all highlighted fields.', mtError, [mbOK],0);
      Abort;
    end;
  end;
end;

procedure TfrmRequestWorkOrderDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datWorkOrder.State in [dsEdit, dsInsert]) or (datWOFollowUps.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datWorkOrder.State in [dsEdit, dsInsert] then datWorkOrder.Post;
      if datWOFollowUps.State in [dsEdit, dsInsert] then datWOFollowUps.Post;
    end
    else
    begin
      datWorkOrder.Cancel;
      datWOFollowUps.Cancel;
    end;
  end;
end;

procedure TfrmRequestWorkOrderDEF.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  qryRequest.Close;
  qryRequest.ParamByName('RequestID').AsInteger := FRequestID;
  qryRequest.Open();
  if qryRequest.RecordCount = 1 then
  begin
    FJobID := qryRequest.FieldByName('JobID').AsInteger;

    qryJobInfo.Close;
    qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
    qryJobInfo.Open();

    qryContacts.Close;
    qryContacts.ParamByName('ContractorID').AsInteger := qryJobInfo.FieldByName('ContractorID').AsInteger;
    qryContacts.ParamByName('JobNumber').AsInteger := qryJobInfo.FieldByName('JobNum').AsInteger;
    qryContacts.Open();

    datWorkOrder.Close;
    datWorkOrder.ParamByName('WOID').AsInteger := FWOID;
    datWorkOrder.Open();
    if datWorkOrder.RecordCount = 0 then datWorkOrder.Insert;
    FRegion := GetRegion(FUserID, qryJobInfo.FieldByName('Sales_Initial').AsString);
    FWONum := GetNextWONumber;
    datWorkOrder.FieldByName('WONum').AsInteger := FWONum;
    datWorkOrder.FieldByName('Cust_Request_Billable').AsString := qryRequest.FieldByName('Billable').AsString;
    datWorkOrder.FieldByName('Who_Requested').AsString := qryRequest.FieldByName('ContactName').AsString;
    datWorkOrder.FieldByName('Who_Requested_Phone').AsString := qryRequest.FieldByName('ContactPhone').AsString;
    datWorkOrder.FieldByName('Problem_Arrises').AsDateTime := qryRequest.FieldByName('SubmittedOn').AsDateTime;
    datWorkOrder.FieldByName('Request_Cause').AsString := qryRequest.FieldByName('CauseOfRequest').AsString;
    datWorkOrder.FieldByName('Cust_Request_Logistics').AsString := qryRequest.FieldByName('RequestedLogistics').AsString;
    datWorkOrder.FieldByName('wocomments').AsString := qryRequest.FieldByName('Observation').AsString;
    datWorkOrder.FieldByName('woJobID').AsInteger := FJobID;
    datWorkOrder.FieldByName('JobNum').AsString := qryJobInfo.FieldByName('JobNum').AsString;
    datWorkOrder.FieldByName('Part').AsString := qryJobInfo.FieldByName('Part').AsString;
    datWorkOrder.FieldByName('wologgedin').AsDateTime := Now;
    datWorkOrder.FieldByName('woCreatedBy').AsString := FUserID;
    datWorkOrder.FieldByName('Request_Turned_In').AsDateTime := qryRequest.FieldByName('SubmittedOn').AsDateTime;
    datWorkOrder.FieldByName('woRegion').AsString := FRegion;
    datWorkOrder.FieldByName('Stage').AsString := '1 - Customer Requests';
    datWorkOrder.FieldByName('woNextFollowupDate').AsDateTime := Now;
  end;
end;

function TfrmRequestWorkOrderDEF.GetNextWONumber: Integer;
begin
  Result := -1;
  try
    spGetNextWONumber.ExecProc;
    Result := spGetNextWONumber.Params.ParamByName('@RETURN_VALUE').AsInteger;
  except
    on E: Exception
    do begin
      Result := -1;
    end;
  end;
end;

function TfrmRequestWorkOrderDEF.GetRegion(const aUserID, aSalesRep: String): String;
begin
  Result := '';
  qryRegion.Close;
  qryRegion.ParamByName('UserID').AsString := aUserID;
  qryRegion.ParamByName('SalesRep').AsString := aSalesRep;
  qryRegion.Open();
  if qryRegion.RecordCount = 1 then
  begin
    Result := qryRegion.FieldByName('Region').AsString;
  end;
  qryRegion.Close;
end;

procedure TfrmRequestWorkOrderDEF.tvFollowUpsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmRequestWorkOrderDEF.tvFollowUpsColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmRequestWorkOrderDEF.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmRequestWorkOrderDEF.tvFollowUpsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvFollowUpsContact) or
      (AItem = tvFollowUpsComments) or
        (AItem = tvFollowUpsFollowUp_Date) then
  begin
    AAllow := True;
  end;
end;

procedure TfrmRequestWorkOrderDEF.tvFollowUpsEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmRequestWorkOrderDEF.mitmDeleteAttachmentClick(Sender: TObject);
begin
  lbFileList.DeleteSelected;
end;

procedure TfrmRequestWorkOrderDEF.SendSQLEmail(sRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.UnPrepare;
  spSendSQLEmail.ParamByName('@USER').Value := FUserID;
  spSendSQLEmail.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.ParamByName('@RECIPIENTS').Value := sRecipients;
  spSendSQLEmail.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.Prepare;
  spSendSQLEmail.ExecProc;
end;

end.
