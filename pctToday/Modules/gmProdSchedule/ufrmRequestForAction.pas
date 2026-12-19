unit ufrmRequestForAction;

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
  System.Actions, Vcl.ActnList, dxUIAClasses, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxButtonEdit, Vcl.Grids, Vcl.DBGrids;

type
  TListBox = class(StdCtrls.TListBox)
  protected
    procedure WMDropFiles(var Message: TWMDropFiles); message WM_DROPFILES;
    procedure CreateWnd; override;
    procedure DestroyWnd; override;
  end;

type
  TfrmRequestForAction = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    lblContractor: TcxLabel;
    lblJobName: TcxLabel;
    edtJobNum: TcxTextEdit;
    pnlRequestforAction: TJvCaptionPanel;
    tvRequests: TcxGridDBTableView;
    lvRequests: TcxGridLevel;
    grdRequests: TcxGrid;
    tvRequestsID: TcxGridDBColumn;
    tvRequestswoID: TcxGridDBColumn;
    tvRequestsType: TcxGridDBColumn;
    tvRequestsComments: TcxGridDBColumn;
    tvRequestsRoom_Num: TcxGridDBColumn;
    tvRequestsCab_Num: TcxGridDBColumn;
    lblWhoRequested: TcxLabel;
    lblProblemArises: TcxLabel;
    edProblemArises: TcxDBDateEdit;
    lblRequestTurnedIn: TcxLabel;
    lblJobDelay: TLabel;
    cbCauseJobDelay: TcxDBComboBox;
    Label4: TLabel;
    cbBillable: TcxDBComboBox;
    lblRequestCause: TLabel;
    lblDiscussed: TLabel;
    dbSolutionDiscussed: TcxDBDateEdit;
    lblCustApproved: TLabel;
    dbCustomerApproved: TcxDBDateEdit;
    Label6: TLabel;
    cbLogistics: TcxDBComboBox;
    edtRequestTurnedIn: TcxTextEdit;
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
    edWhoRequested: TcxDBComboBox;
    btnRFAadd: TBitBtn;
    btnRFAremove: TBitBtn;
    lbFileList: TListBox;
    JvCaptionPanel9: TJvCaptionPanel;
    hlRFAlink: TcxDBHyperLinkEdit;
    grdNotes: TcxGrid;
    tvNotes: TcxGridDBTableView;
    tvNotesLogin_Date: TcxGridDBColumn;
    tvNotesUser_Name: TcxGridDBColumn;
    tvNotesContact: TcxGridDBColumn;
    tvNotesComments: TcxGridDBColumn;
    tvNotesFollowUp_Date: TcxGridDBColumn;
    lvNotes: TcxGridLevel;
    lblComments: TcxLabel;
    memComments: TcxDBMemo;
    spSendSQLEmail: TADOStoredProc;
    ActionList1: TActionList;
    datWorkOrder: TADODataSet;
    dsWorkOrder: TDataSource;
    acSave: TAction;
    acCancel: TAction;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    edtContractor: TcxDBTextEdit;
    edtJob_Name: TcxDBTextEdit;
    edtSales_Initial: TcxDBTextEdit;
    datRequests: TADODataSet;
    dsRequests: TDataSource;
    qryParts: TADODataSet;
    cbPart: TcxComboBox;
    datNotes: TADODataSet;
    dsNotes: TDataSource;
    qryGetSalesRepRegion: TADODataSet;
    insChangeLog: TADOCommand;
    qryRecipients: TADODataSet;
    qryContacts: TADODataSet;
    edtROJobNum: TcxDBTextEdit;
    edtROPart: TcxDBTextEdit;
    qryJobData: TADODataSet;
    dsJobData: TDataSource;
    qryRequestCauses: TADODataSet;
    dsRequestCauses: TDataSource;
    cbRequestCause: TcxDBLookupComboBox;
    edWhoRequestedPhone: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    edtwoclass: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    tvRequestsSave: TcxGridDBColumn;
    cxLabel5: TcxLabel;
    edtDoorOrderDate: TcxDBDateEdit;
    cxLabel6: TcxLabel;
    edtMfgStart: TcxDBDateEdit;
    cxLabel7: TcxLabel;
    edtCommittedDelv: TcxDBDateEdit;
    procedure edtJobNumExit(Sender: TObject);
    procedure cbPartEnter(Sender: TObject);
    procedure cbPartExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvRequestsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvRequestsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvRequestsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvWOFollowupEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvRequestsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvWOFollowupCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvWOFollowupColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvRequestsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvWOFollowupEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cbRequestCauseExit(Sender: TObject);
    procedure mitmDeleteAttachmentClick(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure edWhoRequestedEnter(Sender: TObject);
    procedure edWhoRequestedExit(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure btnRFAaddClick(Sender: TObject);
    procedure btnRFAremoveClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvNotesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvNotesCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvNotesColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvNotesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvNotesEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure FormDestroy(Sender: TObject);
    procedure cbPartKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure datWorkOrderBeforePost(DataSet: TDataSet);
    procedure datNotesBeforePost(DataSet: TDataSet);
    procedure qryJobInfoAfterOpen(DataSet: TDataSet);
    function GetSalesRepRegion(const aSalesRep: String): integer;
    procedure datWorkOrderNewRecord(DataSet: TDataSet);
    procedure datWorkOrderAfterPost(DataSet: TDataSet);
    procedure datRequestsBeforePost(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure datWorkOrderAfterOpen(DataSet: TDataSet);
    procedure cbBillablePropertiesChange(Sender: TObject);
    procedure tvRequestsSavePropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure datRequestsAfterPost(DataSet: TDataSet);
    procedure datNotesAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
    FUserID, FWONum: String;
    FWOID, FRegion: integer;
    NewRequest, FUpdated: boolean;
    procedure CopyToFolder(stTopFolder: String; Files: TListBox);
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
        sSubject: String);
    function GetNextWONumber(): Integer;
    procedure LoadJobInfo;
    procedure EmailCS;
  public
    { Public declarations }
    property WOID: integer read FWOID write FWOID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmRequestForAction: TfrmRequestForAction;

implementation

uses udmProdSchedule, ugasBinder, udmGASBinder, ufrmShowEmailInfo;

{$R *.dfm}

procedure TfrmRequestForAction.btnRFAremoveClick(Sender: TObject);
begin
  inherited;
  if TComponent(Sender).Name = 'btnRFAremove' then lbFileList.DeleteSelected
end;

procedure TfrmRequestForAction.btnRFAaddClick(Sender: TObject);
var i : Integer;
begin
  inherited;
  if JvOpenDialog1.Execute then begin
    for I := 0 to JvOpenDialog1.Files.Count - 1 do  begin
      if TComponent(Sender).Name = 'btnRFAadd' then
      lbFileList.AddItem(JvOpenDialog1.Files[i], nil)
    end;    // for
    JvOpenDialog1.Files.Clear;
  end;
end;

procedure TfrmRequestForAction.btnDeleteClick(Sender: TObject);
begin
  lbFileList.DeleteSelected;
end;

procedure TfrmRequestForAction.acCancelExecute(Sender: TObject);
begin
  datWorkOrder.Cancel;
  datRequests.Cancel;
  datNotes.Cancel;
end;

procedure TfrmRequestForAction.acSaveExecute(Sender: TObject);
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then datWorkOrder.Post;
  if datRequests.State in [dsEdit, dsInsert] then datRequests.Post;
  if datNotes.State in [dsEdit, dsInsert] then datNotes.Post;
  Close;
end;

procedure TfrmRequestForAction.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datWorkOrder.Active and (datWorkOrder.State in [dsInsert,dsEdit])) or
     (datNotes.Active and (datNotes.State in [dsInsert,dsEdit])) or
      (datRequests.Active and (datRequests.State in [dsInsert,dsEdit]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmRequestForAction.btnAddClick(Sender: TObject);
var
  i: Integer;
begin
  if JvOpenDialog1.Execute then
  begin
    for I := 0 to JvOpenDialog1.Files.Count - 1 do
    begin
      if TComponent(Sender).Name = 'btnAdd' then
      begin
        lbFileList.AddItem(JvOpenDialog1.Files[i], nil);
      end;
    end;
  end;
end;

procedure TfrmRequestForAction.EmailCS;
var
  sRecipients: String;
  slBody, slAttachments : TStringList;
  sSubject: String;
  frmShowEmailInfo: TfrmShowEmailInfo;
begin
  Screen.Cursor := crSQLWait;

  sRecipients  := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject      := 'New Request for Action for '''+
    qryJobInfo.FieldByName('JobNum').AsString+''' '''+
    qryJobInfo.FieldByName('Job_Name').AsString+''' - WO# '''+FWoNum+''' ' ;

  qryRecipients.Close;
  qryRecipients.Parameters.ParamByName('Billable').Value := datWorkOrder.FieldByName('Cust_Request_Billable').AsString;
  qryRecipients.Parameters.ParamByName('SalesRep').Value := qryJobInfo.FieldByName('Sales_initial').AsString;
  qryRecipients.Open;

  if qryRecipients.RecordCount = 0 then
  begin
    MessageDlg('There are no recipients for the Sales Rep.', mtInformation, [mbOK], 0);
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
      Add('Request for Action submitted for:'+'<br>');
      Add('<br>');
      Add('               Job #: ' + qryJobInfo.FieldByName('JobNumPart').AsString+'<br>');
      Add('          Contractor: ' + qryJobInfo.FieldByName('Contractor').AsString+'<br>');
      Add('            Job Name: ' + qryJobInfo.FieldByName('Job_Name').AsString+'<br>');
      Add('        Contact Name: ' + datWorkOrder.FieldByName('Who_Requested').AsString+'<br>');
      Add('       Contact Phone: ' + datWorkOrder.FieldByName('Who_Requested_Phone').AsString+'<br>');
      Add('<br>');
      Add('  Detail Description: ' + datRequests.FieldByName('Comments').AsString+'<br>');
      Add('            Billable: ' + datWorkOrder.FieldByName('Cust_Request_Billable').AsString+'<br>');
      Add('                Type: ' + datRequests.FieldByName('Type').AsString+'<br>');
      Add('              Room #: ' + datRequests.FieldByName('Room_Num').AsString+'<br>');
      Add('           Cabinet #: ' + datRequests.FieldByName('Cab_Num').AsString+'<br>');
      Add('          Comments #: ' + datWorkOrder.FieldByName('woComments').AsString+'<br>');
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
    Screen.Cursor := crDefault;
  end;
  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;


function TfrmRequestForAction.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmRequestForAction.cbBillablePropertiesChange(Sender: TObject);
begin
  if qryJobInfo.Active then
  begin
    if (qryJobInfo.FieldByName('Sales_Initial').AsString <> 'PD') and
        (cbBillable.Text = 'Yes') then
      datWorkOrder.FieldByName('woClass').AsString := 'MISC'
    else
    if (qryJobInfo.FieldByName('Sales_Initial').AsString = 'PD') and
        (cbBillable.Text = 'Yes') then
      datWorkOrder.FieldByName('woClass').AsString := 'MISC-D'
    else
    if (cbBillable.Text = 'No') then
      datWorkOrder.FieldByName('woClass').AsString := 'PEND';
  end;
end;

procedure TfrmRequestForAction.cbPartEnter(Sender: TObject);
begin
  if edtJobNum.Text = '' then
  begin
    MessageDlg('Please enter a Job# before picking a part.', mtError, [mbOK], 0);
    edtJobNum.SetFocus;
    exit;
  end;

  cbPart.Properties.Items.Clear;
  qryParts.Close;
  qryParts.Parameters.ParamByName('JobNum').Value := edtJobNum.Text;
  qryParts.Open;
  qryParts.First;
  while not qryParts.Eof do
  begin
    cbPart.Properties.Items.Add(qryParts.FieldByName('Part').AsString);
    qryParts.Next;
  end;
  qryParts.Close;
end;

procedure TfrmRequestForAction.cbPartExit(Sender: TObject);
begin
  LoadJobInfo;
end;

procedure TfrmRequestForAction.cbPartKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then ToolBar1.SetFocus;
end;

procedure TfrmRequestForAction.cbRequestCauseExit(Sender: TObject);
begin
  if ((cbRequestCause.Text = 'Company Error') OR (cbRequestCause.Text = 'Sales Giveaway')) then
  begin
    cbMainDept.Style.Color        := $00B3B3FF;
    edDiscoveredBy.Style.Color    := $00B3B3FF;
    edReportedBy.Style.Color      := $00B3B3FF;
    memErrorComments.Style.Color  := $00B3B3FF;
  end
  else begin
    cbMainDept.Style.Color        := clWindow;
    edDiscoveredBy.Style.Color    := clWhite;
    edReportedBy.Style.Color      := clWhite;
    memErrorComments.Style.Color  := clWindow;
  end;
end;

procedure TfrmRequestForAction.CopyToFolder(stTopFolder: String; Files: TListBox);
var
  items: String;
begin
  Application.ProcessMessages;
  for Items in Files.Items do
  begin
    TFile.Copy(Items,stTopFolder+'\'+ExtractFilename(Items));
  end;
end;

procedure TfrmRequestForAction.datNotesAfterPost(DataSet: TDataSet);
begin
  FUpdated := True;
end;

procedure TfrmRequestForAction.datNotesBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('wonum').AsString := FWONum;
  DataSet.FieldByName('LogInDate').ASDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('JobID').AsString := qryJobInfo.FieldByName('JobNumPart').AsString;
end;

procedure TfrmRequestForAction.datRequestsAfterPost(DataSet: TDataSet);
begin
  FUpdated := True;
end;

procedure TfrmRequestForAction.datRequestsBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('woID').AsInteger := FWOID;
  FUpdated := True;
end;

procedure TfrmRequestForAction.datWorkOrderAfterOpen(DataSet: TDataSet);
begin
  if DataSet.RecordCount = 1 then
  begin
    FWONum := DataSet.FieldByName('wonum').AsString;
    edtJobNum.Visible := False;
    cbPart.Visible := False;
    edtROJobNum.Top := edtJobNum.Top;
    edtROJobNum.Left := edtJobNum.Left;
    edtROJobNum.Width := edtJobNum.Width;
    edtROJobNum.Visible := True;
    edtROPart.Visible := True;
    edtROPart.Top := cbPart.Top;
    edtROPart.Left := cbPart.Left;
    edtROPart.Width := cbPart.Width;

    qryJobData.Close;
    qryJobData.Parameters.ParamByName('JobID').Value := DataSet.FieldByName('woJobID').AsInteger;
    qryJobData.Open;

    edtSales_Initial.DataBinding.DataSource := dsJobData;
    edtContractor.DataBinding.DataSource := dsJobData;
    edtJob_Name.DataBinding.DataSource := dsJobData;
  end
  else
  begin
    FWONum := '?';
    edtJobNum.Visible := True;
    cbPart.Visible := True;
    edtROJobNum.Visible := False;
    edtROPart.Visible := False;
  end;
end;

procedure TfrmRequestForAction.datWorkOrderAfterPost(DataSet: TDataSet);
begin
  FWOID := DataSet.FieldByName('ID').AsInteger;
  if NewRequest then
  begin
    insChangeLog.Parameters.ParamByName('JobNumPart').Value := qryJobInfo.FieldByName('JobNumPart').AsString;
    insChangeLog.Parameters.ParamByName('UserID').Value := FUserID;
    insChangeLog.Parameters.ParamByName('WONum').Value := FWONum;
    insChangeLog.Parameters.ParamByName('WOID').Value := DataSet.FieldByName('ID').AsInteger;
    insChangeLog.Execute();

//    EmailCS;
//    MessageDlg('Your Request for Action has been submitted for processing. ', mtInformation, [mbOK],0);
    Newrequest := False;
    edtJobNum.Visible := False;
    cbPart.Visible := False;
    edtROJobNum.Visible := True;
    edtROPart.Visible := True;
  end;
  FUpdated := True;
end;

procedure TfrmRequestForAction.datWorkOrderBeforePost(DataSet: TDataSet);
var
  stTopFolder, sAppServer: String;
begin
  if (DataSet.FieldByName('Request_Cause').AsString = 'Compnay Error') or
      (DataSet.FieldByName('Request_Cause').AsString = 'Sales Giveaway') then
  begin
    if (Length(DataSet.FieldByName('Error_MainDept').AsString) = 0) or
        (Length(DataSet.FieldByName('Error_DiscoveredBy').AsString) = 0) or
         (Length(DataSet.FieldByName('Error_ReportedBy').AsString) = 0) or
          (Length(DataSet.FieldByName('Error_Comments').AsString) = 0) then
    begin
      MessageDlg('Please fill in all highlighted fields.', mtError, [mbOK],0);
      Abort;
    end;
  end;

  DataSet.FieldByName('woNextFollowUpDate').AsDateTime := datNotes.FieldByName('NewWorkOrderDate').AsDateTime;
  DataSet.FieldByName('woLastFollowDate').AsDateTime := datNotes.FieldByName('LogInDate').AsDateTime;
  DataSet.FieldByName('woLastFollowBy').AsString := datNotes.FieldByName('LoggedInBy').AsString;
  DataSet.FieldByName('wonum').AsString := IntToStr(GetNextWONumber);
  FWONum := DataSet.FieldByName('wonum').AsString;

  if (qryJobInfo.FieldByName('Sales_Initial').AsString <> 'PD') and
      (DataSet.FieldByName('Cust_Request_Billable').AsString = 'Yes') then
    DataSet.FieldByName('woClass').AsString := 'MISC'
  else
  if (qryJobInfo.FieldByName('Sales_Initial').AsString = 'PD') and
      (DataSet.FieldByName('Cust_Request_Billable').AsString = 'Yes') then
    DataSet.FieldByName('woClass').AsString := 'MISC-D'
  else
  if (DataSet.FieldByName('Cust_Request_Billable').AsString = 'No') then
    DataSet.FieldByName('woClass').AsString := 'PEND';

  //ADD MORE ATTACHMENTS
  if lbFileList.Count > 0 then
  begin
    sAppServer := gasBinder.sAppServerName;
    stTopFolder := '\\'+sAppServer+'\Document Management Share2\RFA';
    stTopFolder := stTopFolder + '\' + FWONum;
    if not DirectoryExists(stTopFolder) then CreateDir(stTopFolder);

    CopyToFolder(stTopFolder, lbFileList);
    DataSet.FieldByName('woLinkToRFA').AsString := stTopFolder;
  end;
  lbFileList.Clear;
  NewRequest := DataSet.State = dsInsert;
end;

procedure TfrmRequestForAction.datWorkOrderNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('jobnum').AsInteger := qryJobInfo.FieldByName('JobNum').AsInteger;
  DataSet.FieldByName('part').AsString := qryJobInfo.FieldByName('Part').AsString;
  DataSet.FieldByName('woJobID').AsInteger := qryJobInfo.FieldByName('ID').AsInteger;
  DataSet.FieldByName('wologgedin').AsDateTime := Now;
  DataSet.FieldByName('woCreatedBy').AsString := gasBinder.UserID;
  DataSet.FieldByName('woRegion').AsInteger  := FRegion;
  DataSet.FieldByName('Stage').AsString := '1 - Customer Requests';
  DataSet.FieldByName('woNextFollowupDate').AsDateTime := Now;
  DataSet.FieldByName('Request_Turned_In').AsDateTime := Now;
end;

procedure TfrmRequestForAction.edtJobNumExit(Sender: TObject);
begin
  LoadJobInfo;
end;

procedure TfrmRequestForAction.edWhoRequestedEnter(Sender: TObject);
begin
  edWhoRequested.Properties.Items.Clear;
  qryContacts.Close;
  qryContacts.CommandText :=
      'SELECT DISTINCT Name '+
      'FROM Leads_Contacts '+
      'WHERE ((ContractorID = '+qryJobInfo.FieldByName('ContractorID').AsString+') '+
      '  OR (Job_Number = '''+qryJobInfo.FieldByName('ID').AsString+''')) ';
  qryContacts.Open;
  while not qryContacts.Eof do
  begin
    edWhoRequested.Properties.Items.Add(Trim(qryContacts.FieldByName('Name').AsString));
    qryContacts.Next;
  end;
  qryContacts.Close;
end;

procedure TfrmRequestForAction.edWhoRequestedExit(Sender: TObject);
var
  sContactName : String;
begin
  sContactName := edWhoRequested.Text;
  qryContacts.Close;
  qryContacts.CommandText :=
    'SELECT COALESCE(Cell, HomePhone, Phone) AS Phone FROM Leads_Contacts WHERE Name = '+QuotedStr(sContactName);
  qryContacts.Open;
  if datWorkOrder.State in [dsInsert,dsEdit] then
  begin
    datWorkOrder.FieldByName('Who_Requested_Phone').AsString := qryContacts.FieldByName('Phone').AsString;
  end;
end;

procedure TfrmRequestForAction.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datWorkOrder.State in [dsEdit, dsInsert]) or
      (datRequests.State in [dsEdit, dsInsert]) or
       (datNotes.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datWorkOrder.State in [dsEdit, dsInsert] then datWorkOrder.Post;
      if datRequests.State in [dsEdit, dsInsert] then datRequests.Post;
      if datNotes.State in [dsEdit, dsInsert] then datNotes.Post;
    end;
  end;

  if FUpdated then
  begin
    EmailCS;
    MessageDlg('Your Request for Action has been submitted for processing. ', mtInformation, [mbOK],0);
  end;
end;

procedure TfrmRequestForAction.FormCreate(Sender: TObject);
begin
  DragAcceptFiles(Handle, True);
end;

procedure TfrmRequestForAction.FormDestroy(Sender: TObject);
begin
  DragAcceptFiles(Handle, False);
end;

procedure TfrmRequestForAction.FormShow(Sender: TObject);
begin
  FUpdated := False;
  FWONum := '-1';
  edtRequestTurnedIn.Text := FormatDateTime('mm/dd/yy',Now);

  qryRequestCauses.Close;
  qryRequestCauses.Open;

  datWorkOrder.Close;
  datWorkOrder.Parameters.ParamByName('WOID').Value := FWOID;
  datWorkOrder.Open;

  datRequests.Close;
  datRequests.Parameters.ParamByName('WOID').Value := FWOID;
  datRequests.Open;

  datNotes.Close;
  datNotes.Parameters.ParamByName('WONum').Value := FWONum;
  datNotes.Open;

  Toolbar1.SetFocus;
end;

function TfrmRequestForAction.GetNextWONumber: Integer;
var
  sp: TADOStoredProc;
begin
  Result := -1;         // Assume Error

  sp := TADOStoredProc.Create(nil);
  with sp do
  begin
    try
      Connection := dmProdSchedule.dbMPCS;
      ProcedureName := 'spGetNextWONumber';
      with Parameters.AddParameter do
      begin
        Name := '@RETURN_VALUE';
        Direction := pdReturnValue;
        DataType := ftInteger;
        Value := 0;
      end;

      try
        ExecProc;
        // The procedure returns a -1 if an error occurs.
        Result := Parameters.ParamByName('@RETURN_VALUE').Value;
      except
        on E: Exception do
        begin
          raise Exception.Create('Cannot generate new WO# '+
            ' Error: ' + E.Message);
          Result := -1;
        end;
      end;
    finally
      sp.Free;
    end;
  end;
end;

function TfrmRequestForAction.GetSalesRepRegion(const aSalesRep: String): integer;
begin
  Result := 0;
  qryGetSalesRepRegion.Close;
  qryGetSalesRepRegion.Parameters.ParamByName('SalesRep').Value := aSalesRep;
  qryGetSalesRepRegion.Open;
  if qryGetSalesRepRegion.RecordCount = 1 then
    Result := qryGetSalesRepRegion.FieldByName('Region').AsInteger;
  qryGetSalesRepRegion.Close;
end;

procedure TfrmRequestForAction.tvNotesCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmRequestForAction.tvNotesColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmRequestForAction.tvNotesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := True;
  if tvNotes.Controller.SelectedRowCount <> 0 then AAllow:= False;
end;

procedure TfrmRequestForAction.tvNotesEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmRequestForAction.tvNotesKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvNotes.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmRequestForAction.tvRequestsCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmRequestForAction.tvRequestsColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmRequestForAction.tvRequestsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := True;
  if tvRequests.Controller.SelectedRowCount <> 0 then AAllow:= False;
end;

procedure TfrmRequestForAction.tvRequestsEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmRequestForAction.tvRequestsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvRequests.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmRequestForAction.tvRequestsSavePropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  if datWorkOrder.State in [dsEdit, dsInsert] then datWorkOrder.Post;
  if datRequests.State in [dsEdit, dsInsert] then datRequests.Post;
  if datNotes.State in [dsEdit, dsInsert] then datNotes.Post;
end;

procedure TfrmRequestForAction.gvWOFollowupCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  AAllow:= False;
end;

procedure TfrmRequestForAction.gvWOFollowupColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmRequestForAction.gvWOFollowupEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmRequestForAction.gvWOFollowupEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmRequestForAction.LoadJobInfo;
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobNum').Value := edtJobNum.Text;
  qryJobInfo.Parameters.ParamByName('Part').Value := cbPart.Text;
  qryJobInfo.Open;

  cbBillable.Enabled := qryJobInfo.RecordCount = 1;
  edWhoRequested.Enabled := qryJobInfo.RecordCount = 1;
  edWhoRequestedPhone.Enabled := qryJobInfo.RecordCount = 1;
  edProblemArises.Enabled := qryJobInfo.RecordCount = 1;
  cbRequestCause.Enabled := qryJobInfo.RecordCount = 1;
  memComments.Enabled := qryJobInfo.RecordCount = 1;
  cbCauseJobDelay.Enabled := qryJobInfo.RecordCount = 1;
  dbSolutionDiscussed.Enabled := qryJobInfo.RecordCount = 1;
  dbCustomerApproved.Enabled := qryJobInfo.RecordCount = 1;
  cbLogistics.Enabled := qryJobInfo.RecordCount = 1;
  btnRFAadd.Enabled := qryJobInfo.RecordCount = 1;
  btnRFAremove.Enabled := qryJobInfo.RecordCount = 1;
  cbMainDept.Enabled := qryJobInfo.RecordCount = 1;
  edDiscoveredBy.Enabled := qryJobInfo.RecordCount = 1;
  edReportedBy.Enabled := qryJobInfo.RecordCount = 1;
  memErrorComments.Enabled := qryJobInfo.RecordCount = 1;
  grdRequests.Enabled := qryJobInfo.RecordCount = 1;
  grdNotes.Enabled := qryJobInfo.RecordCount = 1;
  lbFileList.Enabled := qryJobInfo.RecordCount = 1;
  if qryJobInfo.RecordCount = 1 then cbBillable.SetFocus;
end;

procedure TfrmRequestForAction.mitmDeleteAttachmentClick(Sender: TObject);
begin
  lbFileList.DeleteSelected;
end;

procedure TfrmRequestForAction.qryJobInfoAfterOpen(DataSet: TDataSet);
begin
    FRegion := GetSalesRepRegion(DataSet.FieldByName('Sales_Initial').AsString);
end;

procedure TfrmRequestForAction.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

{ TListBox }

procedure TListBox.CreateWnd;
begin
  inherited;
  DragAcceptFiles(Handle, true);
end;

procedure TListBox.DestroyWnd;
begin
  DragAcceptFiles(Handle, false);
  inherited;
end;

procedure TListBox.WMDropFiles(var Message: TWMDropFiles);
var
  filecount, I: integer;
  fn: array[0..MAX_PATH-1] of char;
begin
  filecount := DragQueryFile(Message.Drop, $FFFFFFFF, fn, MAX_PATH);

  if DragQueryFile(Message.Drop, 0, fn, MAX_PATH) = 0 then Exit;

  for I:= 0 to FileCount - 1 do
  begin
    DragQueryFile(Message.Drop, I, fn, MAX_PATH);
    if Items.IndexOf(fn) = -1 then Items.Add(fn);
  end;
end;

end.
