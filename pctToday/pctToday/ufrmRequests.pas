unit ufrmRequests;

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
  Data.Win.ADODB, System.UITypes, dxScrollbarAnnotations, Vcl.AppEvnts;

type
  TListBox = class(StdCtrls.TListBox)
  protected
    procedure WMDropFiles(var Message: TWMDropFiles); message WM_DROPFILES;
    procedure CreateWnd; override;
    procedure DestroyWnd; override;
  end;

type
  TfrmRequests = class(TPCTSecureForm)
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
    cbPart: TcxComboBox;
    edJobNum: TcxTextEdit;
    edContractor: TcxTextEdit;
    edJobName: TcxTextEdit;
    edSalesRep: TcxTextEdit;
    pnlRequestforAction: TJvCaptionPanel;
    gvRequests: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvRequestsID: TcxGridDBColumn;
    gvRequestswoID: TcxGridDBColumn;
    gvRequestsType: TcxGridDBColumn;
    gvRequestsComments: TcxGridDBColumn;
    gvRequestsRoom_Num: TcxGridDBColumn;
    gvRequestsCab_Num: TcxGridDBColumn;
    lblWhoRequested: TcxLabel;
    lblProblemArises: TcxLabel;
    edProblemArises: TcxDBDateEdit;
    lblRequestTurnedIn: TcxLabel;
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
    edWhoRequestedPhone: TcxDBTextEdit;
    edRequestTurnedIn: TcxTextEdit;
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
    cxGrid2: TcxGrid;
    gvRequestNotes: TcxGridDBTableView;
    gvRequestNotesLogin_Date: TcxGridDBColumn;
    gvRequestNotesUser_Name: TcxGridDBColumn;
    gvRequestNotesContact: TcxGridDBColumn;
    gvRequestNotesComments: TcxGridDBColumn;
    gvRequestNotesFollowUp_Date: TcxGridDBColumn;
    cxGrid2Level1: TcxGridLevel;
    lblComments: TcxLabel;
    memComments: TcxDBMemo;
    spSendSQLEmail: TADOStoredProc;
    procedure edJobNumExit(Sender: TObject);
    procedure cbPartEnter(Sender: TObject);
    procedure cbPartExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure gvRequestsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvRequestsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvRequestsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvWOFollowupEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvRequestsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvWOFollowupCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvWOFollowupColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvRequestsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvWOFollowupEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnPostClick(Sender: TObject);
    procedure cbBillablePropertiesEditValueChanged(Sender: TObject);
    procedure cbRequestCauseExit(Sender: TObject);
    procedure mitmDeleteAttachmentClick(Sender: TObject);
    procedure btnAttachClick(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure edWhoRequestedEnter(Sender: TObject);
    procedure edWhoRequestedExit(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure btnRFAaddClick(Sender: TObject);
    procedure btnRFAremoveClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvRequestNotesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvRequestNotesCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvRequestNotesColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvRequestNotesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvRequestNotesEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure FormDestroy(Sender: TObject);
    procedure cbPartKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    FContractorID: integer;
    procedure CopyToFolder(stTopFolder: String; Files: TListBox);
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
        sSubject: String);
    function GetNextWONumber(): Integer;
  public
    { Public declarations }
    sJobID, sWOID, sWoNum, sSelectedDashboardUser, sJobNumFull, sAction, sfna, sfna2, sJobNum, sPart, sNextWONum, sWORegion   : String;
    sType, sDetail, sRoom, sCab, sChangeBy : String;
    dtNewDateOut, dtChangeDate : tDateTime;
    procedure LoadJobInfo;
    procedure EmailCS;
  end;

var
  frmRequests: TfrmRequests;

implementation

uses udmSalesDashboard, ufrmPctToday, udmPctToday, ugasBinder, udmGasBinder,
  ufrmShowEmailInfo;

{$R *.dfm}

procedure TfrmRequests.btnAttachClick(Sender: TObject);
begin
  inherited;
  EmailCS;
end;

procedure TfrmRequests.btnCancelClick(Sender: TObject);
begin
  inherited;

  dmPctToday.qryRequests.Cancel;
  dmPctToday.qryRequestNotes.Cancel;  
  dmPctToday.qryWorkorder2.Cancel;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmRequests.btnRFAremoveClick(Sender: TObject);
begin
  inherited;
  if TComponent(Sender).Name = 'btnRFAremove' then
    lbFileList.DeleteSelected
end;

procedure TfrmRequests.btnRFAaddClick(Sender: TObject);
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

procedure TfrmRequests.btnDeleteClick(Sender: TObject);
begin
  inherited;
  lbFileList.DeleteSelected;
end;

procedure TfrmRequests.btnPostClick(Sender: TObject);
var
  sJobNum, sPart, sSql1 : String;
  stTopFolder : String;
  sAppServer: String;
begin
  inherited;
  Toolbar1.SetFocus;

  //IF Company Error, require Process Improvement Fields
  if ((cbRequestCause.Text = 'Company Error') OR (cbRequestCause.Text = 'Sales Giveaway')) then
  begin
    if (cbMainDept.Text = '') OR (edDiscoveredBy.Text = '') OR (edReportedBy.Text = '') OR (memErrorComments.Text = '') then
    begin
      Toolbar1.SetFocus;
      MessageDlg('Please fill in all highlighted fields.', mtError, [mbOK],0);
      exit;
    end;
  end;

  sJobNum := edJobNum.Text;
  sPart   := cbPart.Text;

  if sPart <> '' then
    sJobNumFull := sJobNum + '-' + sPart
  else
    sJobNumFull:= sJobNum;

  if sAction = 'EDIT' then
  begin
    with dmPctToday.qryWorkorder2 do
    begin
      if (State = dsInsert) or (State = dsEdit) then
      begin
        Edit;
        Post;
      end;
    end;

    //post request information
    with dmPctToday.qryRequests do
    begin
      if (State = dsInsert) or (State = dsEdit) then
      begin
        dmPctToday.qryRequests.Edit;
        dmPctToday.qryRequests.FieldValues['woID'] := sWOID;
        Post;
      end;
    end;

  //post followup information
    with dmPctToday.qryRequestNotes do
    begin
      if (State = dsInsert) or (State = dsEdit) then
      begin
        if (dmPctToday.qryWorkOrder2.State <> dsEdit) and (dmPctToday.qryWorkOrder2.State <> dsInsert) then
          dmPctToday.qryWorkOrder2.Edit;
        dmPctToday.qryWorkOrder2.FieldValues['woNextFollowUpDate'] := FieldValues['NewWorkOrderDate'];
        dmPctToday.qryWorkOrder2.FieldValues['woLastFollowDate'] := FieldValues['LogInDate'];
        dmPctToday.qryWorkOrder2.FieldValues['woLastFollowBy']  := FieldValues['LoggedInBy'];
        dmPctToday.qryWorkOrder2.FieldValues['woClass'] := 'PEND';
        dmPctToday.qryWorkOrder2.Post;
        dmPctToday.qryRequestNotes.Edit;
        dmPctToday.qryRequestNotes.FieldValues['wonum'] := sWoNum;
        dmPctToday.qryRequestNotes.FieldValues['LogInDate']:= Now;
        dmPctToday.qryRequestNotes.FieldValues['LoggedInBy']:= gasBinder.UserID; //.Identification.LocalUserName;
        dmPctToday.qryRequestNotes.FieldValues['JobID']:= sJobNumFull;
        Post;
      end;
    end;

    //ADD MORE ATTACHMENTS
    if lbFileList.Count > 0 then
    begin
      sAppServer := gasBinder.sAppServerName;
      stTopFolder := '\\'+sAppServer+'\Document Management Share\RFA';
      stTopFolder := stTopFolder + '\' + sWoNum;
      if not DirectoryExists(stTopFolder) then CreateDir(stTopFolder);

      CopyToFolder(stTopFolder, lbFileList);
      // update the link field.
      with dmSalesDashboard.ADOCommand1 do begin
        CommandText := 'UPDATE Workorder SET woLinkToRFA = '''+stTopFolder+''' WHERE wonum = '''+sWoNum+''' ';
        Execute;
      end;
      lbFileList.Clear;
    end;
  end;

 //INSERT NEW RECORD TO WORKORDER TABLE
  if sAction = 'INSERT' then
  begin
  //FIND REGION INFO
    with dmPctToday.qrySearchGB do
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT ISNULL(woRegion,0) AS woRegion FROM Users WHERE UserID = ''' + gasBinder.UserID + '''');
      Open;
      sWORegion:= FieldByName('woRegion').AsString;

    if sWORegion = '0' then
      begin
        with dmPctToday.qrySearchGB do
        begin
          Close;
          SQL.Clear;
          SQL.Add('SELECT ISNULL(woRegion,0)  AS woRegion FROM Users WHERE UserInitials2 = '''+edSalesRep.Text+''' ');
          Open;
          sWORegion:= FieldByName('WoRegion').AsString;
        end;
      end;
    end;

    //POST NEW WORKORDER RECORD
    with dmPctToday.qryWorkorder2 do
    begin
      if (State = dsInsert) or (State = dsEdit) then
      begin
        Edit;
        FieldValues['jobnum']             := sJobNum;
        FieldValues['part']               := sPart;
        FieldValues['wonum']              := sNextWoNum;
        FieldValues['woJobID']            := sJobID;
        FieldValues['wologgedin']         := Now;
        FieldValues['woCreatedBy']        := gasBinder.UserID;
        FieldValues['Request_Turned_In']  := edRequestTurnedIn.Text;
        FieldValues['woRegion']           := StrToIntDef(sWORegion,0);
        FieldValues['Stage']              := '1 - Customer Requests';
        FieldValues['woClass']            := 'PEND';
        FieldValues['woNextFollowupDate'] := Now;
        Post;
        sWOID := FieldValues['ID'];
      end;
    end;

    //CREATE FOLLOWUP FOR NEW REQUEST
//    sSql1 := ' INSERT into ChangeLog_WorkOrder (jobID, LogInDate, LoggedInBy, Contact, Comment, NewWorkOrderDate, wonum) ';
//    sSql1 := sSql1 + ' VALUES ('''+sJobNumFull+''', '''+DateToStr(Now)+''', ''pctToday'', ''SYSTEM'',''New Request for Action. Followup as needed.'','''+DateToStr(Now)+''','''+sNextWoNum+''') ';
    sSql1 :=
      'INSERT INTO ChangeLog_WorkOrder '+
      '  (jobID '+
      '  ,LogInDate '+
      '  ,LoggedInBy '+
      '  ,Contact '+
      '  ,Comment '+
      '  ,NewWorkOrderDate '+
      '  ,wonum) '+
      'VALUES '+
      '  ('+QuotedStr(sJobNumFull)+' '+
      '  ,'+QuotedStr(DateToStr(Now))+' '+
      '  ,'+QuotedStr(gasBinder.UserID)+' '+
      '  ,'+QuotedStr('SYSTEM')+' '+
      '  ,'+QuotedStr('New Request for Action. Followup as needed.')+' '+
      '  ,'+QuotedStr(DateToStr(Now))+' '+
      '  ,'+QuotedStr(sNextWoNum)+') ';

    dmPctToday.ADOCommand1.CommandText := sSql1;
    dmPctToday.ADOCommand1.Execute;
//  end;

    //post request information
    with dmPctToday.qryRequests do
    begin
      if (State = dsInsert) or (State = dsEdit) then
      begin
        dmPctToday.qryRequests.Edit;
        dmPctToday.qryRequests.FieldValues['woID'] := sWOID;
        Post;
      end;
    end;

    //post followup information
    with dmPctToday.qryRequestNotes do
    begin
      if (State = dsInsert) or (State = dsEdit) then
      begin
        if (dmPctToday.qryWorkOrder2.State <> dsEdit) and (dmPctToday.qryWorkOrder2.State <> dsInsert) then
          dmPctToday.qryWorkOrder2.Edit;
        dmPctToday.qryWorkOrder2.FieldValues['woNextFollowUpDate'] := FieldValues['NewWorkOrderDate'];
        dmPctToday.qryWorkOrder2.FieldValues['woLastFollowDate']   := FieldValues['LogInDate'];
        dmPctToday.qryWorkOrder2.FieldValues['woLastFollowBy']     := FieldValues['LoggedInBy'];
        dmPctToday.qryWorkOrder2.Post;
        dmPctToday.qryRequestNotes.Edit;
        dmPctToday.qryRequestNotes.FieldValues['wonum'] := sWoNum;
        dmPctToday.qryRequestNotes.FieldValues['LogInDate']:= Now;
        dmPctToday.qryRequestNotes.FieldValues['LoggedInBy']:= gasBinder.UserID; //.Identification.LocalUserName;
        dmPctToday.qryRequestNotes.FieldValues['JobID']:= sJobNumFull;
        Post;
      end;
    end;

    //FIND ATTACHMENTS
    if lbFileList.Count > 0 then
    begin
      stTopFolder := '\\PCT-FS1\fs01$\Document Management Share\RFA';
      stTopFolder := stTopFolder + '\' + sNextWoNum;
      if not DirectoryExists(stTopFolder) then CreateDir(stTopFolder);
      CopyToFolder(stTopFolder, lbFileList);
      // update the link field.
      with dmSalesDashboard.ADOCommand1 do
      begin
        CommandText := 'UPDATE Workorder SET woLinkToRFA = '''+stTopFolder+''' WHERE wonum = '''+sNextWoNum+''' ';
        Execute;
      end;
    end;

    //find request Types to include in email
    with dmPctToday.qrySearchMPCS do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Workorder_Requests WHERE woID = '''+sWOID+''' ');
      Open;
      First;
        sType   := VarNullToString(FieldValues['Type']);
        sDetail := VarNullToString(FieldValues['Comments']);
        sRoom   := VarNullToString(FieldValues['Room_Num']);
        sCab    := VarNullToString(FieldValues['Cab_Num']);
    end;

    EmailCS;
    MessageDlg('Your Request for Action has been submitted for processing. ', mtInformation, [mbOK],0);
    dmSalesDashboard.qryWorkorder.Close;
    dmSalesDashboard.qryWorkorder.Open;
    sAction := 'EDIT';
    edJobNum.Enabled  := False;
    cbPart.Enabled    := False;
  end; /////////////////////////////////////////////////////////////////END INSERT RECORD

  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
end;

procedure TfrmRequests.btnAddClick(Sender: TObject);
var i: Integer;
begin
  inherited;

  if JvOpenDialog1.Execute then begin
    for I := 0 to JvOpenDialog1.Files.Count - 1 do  begin
      if TComponent(Sender).Name = 'btnAdd' then begin
        lbFileList.AddItem(JvOpenDialog1.Files[i], nil);
        end;
      end;    // for
//    JvOpenDialog1.Files.Clear;
  end;
end;

procedure TfrmRequests.EmailCS;
var
  sRecipients: String;
  slBody, slAttachments : TStringList;
  sSubject: String;
  frmShowEmailInfo: TfrmShowEmailInfo;
begin

  Screen.Cursor := crSQLWait;

  sRecipients  := '';
  slBody        := TSTringList.Create;
  slAttachments := TSTringList.Create;
  sSubject      := 'New Request for Action for '''+edJobNum.Text+''' '''+edJobName.Text+''' - WO# '''+sNextWoNum+''' ' ;

  // Find email address of Sales Team
  with dmGasBinder.qrySearch1 do
  begin
    sql.Clear;
    sql.Add('Select * from Users where Status = ''ENABLED'' AND ((UserInitials = '''+edSalesRep.Text+''') OR ((NotifyNewRFA = 1) AND (woRegion = '''+sWORegion+''')))  ');
    Open;
    while not EOF do
    begin
      if RecordCount > 0 then
      begin
//      slRecipients.Add('helpdesk@precisioncabinets.com');
        sRecipients := sRecipients + dmgasBinder.qrySearch1.FieldByName('email').AsString+';';
        Next;
      end;
    end;
  end;

  // body
  with slBody do
  begin
    Add('Request for Action submitted for:'+'<br>');
    Add('<br>');
    Add('               Job #: ' + sJobNumFull+'<br>');
    Add('          Contractor: ' + edContractor.Text+'<br>');
    Add('            Job Name: ' + edJobName.Text+'<br>');
    Add('        Contact Name: ' + edWhoRequested.Text+'<br>');
    Add('       Contact Phone: ' + edWhoRequestedPhone.Text+'<br>');
    Add('<br>');
    Add('  Detail Description: ' + sDetail+'<br>');
    Add('            Billable: ' + cbBillable.Text+'<br>');
    Add('                Type: ' + sType+'<br>');
    Add('              Room #:' + sRoom+'<br>');
    Add('           Cabinet #:' + sCab+'<br>');
    Add('<br>');
    Add('Will Cause Job Delay? ' + cbCauseJobDelay.Text+'<br>');
    Add('=========================================================================================================='+'<br>');
    Add('<br>');
    Add('Customer Service has been notified of your new Request for Action. '+'<br>');
    Add('<br>');
    Add('=========================================================================================================='+'<br>');
  end;  // with Body

//  SendgbEmail(slRecipients, slBody, slAttachments, sSubject);  // send email
//  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);  // send email

  if ContainsText(dmGasBinder.sServer,'LETO') then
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
  screen.cursor := crArrow;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;


function TfrmRequests.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmRequests.cbBillablePropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmRequests.cbPartEnter(Sender: TObject);
begin
  inherited;
  if edJobNum.Text = '' then begin
    MessageDlg('Please enter a job number before picking a part.', mtError, [mbOK], 0);
    edJobNum.SetFocus;
    exit;
  end;

  cbPart.Clear;      
  //load parts list
  with dmSalesDashboard.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT Part FROM PCJOBDATA WHERE JobNum = '''+edJobNum.Text+''' ORDER BY Part');
    Open;
    First;
    while not Eof do begin
      cbPart.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
  end;    // with
end;

procedure TfrmRequests.cbPartExit(Sender: TObject);
begin
  inherited;
  LoadJobInfo;
end;

procedure TfrmRequests.cbPartKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then ToolBar1.SetFocus;
end;

procedure TfrmRequests.cbRequestCauseExit(Sender: TObject);
begin
  inherited;
  if ((cbRequestCause.Text = 'Company Error') OR (cbRequestCause.Text = 'Sales Giveaway')) then begin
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

procedure TfrmRequests.CopyToFolder(stTopFolder: String; Files: TListBox);
var
  items: String;
begin
  Application.ProcessMessages;

  for Items in Files.Items do
  begin
    TFile.Copy(Items,stTopFolder+'\'+ExtractFilename(Items));
  end;

//  with StFileOperation1 do begin
//    Destination := stTopFolder;
//    Operation   := fopCopy;
//    SourceFiles.Clear;
//    SourceFiles := Files.Items;
//    Execute;
//  end;    // with
end;

procedure TfrmRequests.edJobNumExit(Sender: TObject);
begin
  inherited;
  LoadJobInfo;
end;

procedure TfrmRequests.edWhoRequestedEnter(Sender: TObject);
begin
  inherited;
  // clear out existing values
  edWhoRequested.Properties.Items.Clear;
  with dmPctToday.qrySearchMPCS do
  begin
    sql.Clear;
    SQL.Add(
      'SELECT DISTINCT Name '+
      'FROM Leads_Contacts '+
      'WHERE ((ContractorID = '+IntToStr(FContractorID)+') OR (Job_Number = '''+sJobID+''')) '
        );
    Open;
    while not Eof do
    begin
      edWhoRequested.Properties.Items.Add(Trim(FieldByName('Name').AsString));
      Next;
    end;    // while
    Close;
  end;
end;

procedure TfrmRequests.edWhoRequestedExit(Sender: TObject);
var sContactName : String;
begin
  inherited;
  sContactName := edWhoRequested.Text;
  //find phone number based on contact namee
    with dmPctToday.qrySearchMPCS do begin
      sql.Clear;
      SQL.Add('SELECT COALESCE(Cell, HomePhone, Phone) AS Phone FROM Leads_Contacts WHERE Name = '''+sContactName+''' ');
      Open;
      if dmPctToday.dsWorkorder2.DataSet.State in [dsInsert,dsEdit] then
      begin
          dmPctToday.dsWorkorder2.DataSet.FieldByName('Who_Requested_Phone').AsString :=
            frmPctToday.VarNullToString(FieldValues['Phone'])
      end;
    end;
end;

procedure TfrmRequests.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  if btnPost.Enabled then begin
    if MessageDlg('You have new data that has not been posted to the database.'
        + #10 + #13 + 'Do you want to post this data now?',
        mtConfirmation, [mbYes, mbNo], 0) = mrYes then
          btnPost.Click
    else
      btnCancel.Click;
  end;
  frmPctToday.btnCSRefreshData.Click;
  FreeAndNil(frmRequests);
end;

procedure TfrmRequests.FormCreate(Sender: TObject);
begin
  FormRev := '1.1h';
  inherited;
  DragAcceptFiles(Handle, True);
end;

procedure TfrmRequests.FormDestroy(Sender: TObject);
begin
  DragAcceptFiles(Handle, False);
  inherited;
end;

procedure TfrmRequests.FormShow(Sender: TObject);
begin
  inherited;

  Toolbar1.SetFocus;

  if sAction = 'EDIT' then
  begin
    with dmPctToday.qryRequests do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Workorder_Requests WHERE woID = '''+sWoID+''' ');
      Open;
    end;

    with dmPctToday.qryWorkorder2 do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Workorder WHERE ID = '''+sWoID+''' ');
      Open;
    end;

    with dmPctToday.qryRequestNotes do
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM Changelog_Workorder WHERE wonum  = ''' + sWoNum + ''' ORDER BY LogInDate DESC');
      Open;
    end;
    edJobNum.Text     := sJobNum;
    edJobNum.Enabled  := False;
    cbPart.Text       := sPart;
    cbPart.Enabled    := False;
    LoadJobInfo;
  end;

  if sAction = 'INSERT' then
  begin
    //FIND NEXT WO # & UPDATE WITH NEXT WO #
    sNextWoNum := IntToStr(GetNextWONumber);


//    with dmPctToday.qrySearch3 do
//    begin
//      Close;
//      sql.Clear;
//      sql.Add('Select * from NextWONumber where UserID = ''WO'' ');
//      Open;
//      sNextWoNum := FieldByName('NextWONum').AsString;
//      Edit;
//      FieldByName('NextWONum').AsInteger := StrToInt(sNextWonum) + 1;
//      Post;
//    end; // end get next workorder

    with dmPctToday.qryRequests do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Workorder_Requests WHERE woID = ''0'' ');
      Open;
    end;

    with dmPctToday.qryWorkorder2 do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Workorder WHERE ID = ''0'' ');
      Open;
    end;

    with dmPctToday.qryRequestNotes do
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM Changelog_Workorder WHERE wonum = ''0'' ');
      Open;
    end;
    edRequestTurnedIn.Text := DateToStr(Now);
   end;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

function TfrmRequests.GetNextWONumber: Integer;
var
  sp: TADOStoredProc;
  Msgs: TStringList;
begin
  Result := -1;         // Assume Error

  sp := TADOStoredProc.Create(nil);
  with sp do
  begin
    try
      Connection := dmpctToday.dbMPCS;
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

procedure TfrmRequests.gvRequestNotesCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmRequests.gvRequestNotesColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmRequests.gvRequestNotesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := True;
  if gvRequestNotes.Controller.SelectedRowCount <> 0 then
    AAllow:= False;
end;

procedure TfrmRequests.gvRequestNotesEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmRequests.gvRequestNotesKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if gvRequestNotes.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmRequests.gvRequestsCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmRequests.gvRequestsColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmRequests.gvRequestsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := True;
  if gvRequests.Controller.SelectedRowCount <> 0 then
    AAllow:= False;
end;

procedure TfrmRequests.gvRequestsEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmRequests.gvRequestsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if gvRequests.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmRequests.gvWOFollowupCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
    AAllow:= False;
end;

procedure TfrmRequests.gvWOFollowupColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmRequests.gvWOFollowupEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;

end;

procedure TfrmRequests.gvWOFollowupEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmRequests.LoadJobInfo;
begin
  // handle jobnumber
  with dmSalesDashboard.qryJobInfo do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM PCJobData WHERE JobNum = ''' + edJobNum.Text + '''');
      if cbPart.Text <> '' then
      SQL.Add('AND Part = ''' + cbPart.Text + '''');
    Open;
    sJobID            := FieldValues['ID'];
    edSalesRep.Text   := FieldValues['Sales_Initial'];
    edContractor.Text := FieldValues['Contractor'];
    edJobName.Text    := FieldValues['Job_Name'];
    FContractorID := FieldByName('ContractorID').AsInteger;
//    edJobLocation.Text:= FieldValues['Job_Location'];
    end;

    cbBillable.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;
    edWhoRequested.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;
    edWhoRequestedPhone.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;
    edProblemArises.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;
    cbRequestCause.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;
    memComments.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;
    cbCauseJobDelay.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;
    dbSolutionDiscussed.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;
    dbCustomerApproved.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;
    cbLogistics.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;
    btnRFAadd.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;
    btnRFAremove.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;
    cbMainDept.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;
    edDiscoveredBy.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;
    edReportedBy.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;
    memErrorComments.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;
    cxGrid1.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;
    cxGrid2.Enabled := dmSalesDashboard.qryJobInfo.RecordCount = 1;

    btnPost.Enabled := True;
    btnCancel.Enabled := True;
end;

procedure TfrmRequests.mitmDeleteAttachmentClick(Sender: TObject);
begin
  inherited;
  lbFileList.DeleteSelected;
end;

procedure TfrmRequests.SendSQLEmail(lstRecipients: String; slBody,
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
