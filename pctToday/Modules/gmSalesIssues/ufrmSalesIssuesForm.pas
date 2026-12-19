unit ufrmSalesIssuesForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, PCTResetGrid,
  PCTRefreshButton, ToolWin, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  dxSkinsCore, cxGraphics, cxMaskEdit, cxDropDownEdit, cxTextEdit,
  cxDBEdit, cxControls, cxContainer, cxEdit, cxLabel, cxCalendar, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPSContainerLnk, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, cxTimeEdit, StdCtrls, JvExStdCtrls,
  JvScrollBar, JvExForms, JvScrollBox, dxPScxCommon, cxMemo, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, Data.Win.ADODB, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPSLbxLnk, dxScrollbarAnnotations, System.UITypes, dxPScxExtDBEditorLnks,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, System.Actions, Vcl.ActnList,
  dxPSImgLnk, cxDBLookupComboBox, cxButtons, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmSalesIssuesForm = class(TPCTSecureForm)
    dxComponentPrinter1: TdxComponentPrinter;
    spSendSQLEmail: TADOStoredProc;
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    datSalesIssues: TADODataSet;
    dsSalesIssues: TDataSource;
    datFollowUp: TADODataSet;
    dsFollowUp: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    cmdUpdatePCJobData: TADOCommand;
    ADOQuery1: TADOQuery;
    qryCounts: TADODataSet;
    pnlJobInfo: TJvCaptionPanel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    edSalesRep: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    lblContractor: TcxLabel;
    cbSalesIssuesCompleted: TcxDBDateEdit;
    cbSalesIssuesImplemented: TcxDBDateEdit;
    cbSalesIssuesAnswered: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    edPart: TcxDBTextEdit;
    pnlSalesIssues: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvSalesIssues: TcxGridDBTableView;
    gvSalesIssuesID: TcxGridDBColumn;
    gvSalesIssuesJobID: TcxGridDBColumn;
    gvSalesIssuesIssueLoggedInDate: TcxGridDBColumn;
    gvSalesIssuesIssueLoggedInBy: TcxGridDBColumn;
    gvSalesIssuesRoomNum: TcxGridDBColumn;
    gvSalesIssuesRoomName: TcxGridDBColumn;
    gvSalesIssuesIssueType: TcxGridDBColumn;
    gvSalesIssuesIssueCategory: TcxGridDBColumn;
    gvSalesIssuesDescription: TcxGridDBColumn;
    gvSalesIssuesSolution: TcxGridDBColumn;
    gvSalesIssuesSolutionLoggedInDate: TcxGridDBColumn;
    gvSalesIssuesSolutionLoggedInBy: TcxGridDBColumn;
    gvSalesIssuesSolutionImplementedDate: TcxGridDBColumn;
    gvSalesIssuesSolutionImplementedBy: TcxGridDBColumn;
    gvSalesIssuesSolutionNotes: TcxGridDBColumn;
    gvSalesIssuesSalesIssuePurged: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    pnlBidFollowUp: TJvCaptionPanel;
    grdFollowUp: TcxGrid;
    gvFollowup: TcxGridDBTableView;
    gvFollowupLogin_Date: TcxGridDBColumn;
    gvFollowupUser_Name: TcxGridDBColumn;
    gvFollowupContact: TcxGridDBColumn;
    gvFollowupComments: TcxGridDBColumn;
    gvFollowupTotalIssues: TcxGridDBColumn;
    gvFollowupPendingIssues: TcxGridDBColumn;
    grdFollowUpLevel1: TcxGridLevel;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvSalesIssuesTaskID: TcxGridDBColumn;
    qryTasks: TADODataSet;
    dsTasks: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton5: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton3: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnNotifySalesRep: TToolButton;
    btnNotifyCustomApps: TToolButton;
    ToolButton6: TToolButton;
    btnProjectSalesIssues: TcxButton;
    cxLabel9: TcxLabel;
    mIssuesList: TcxDBMemo;
    dsIssuesList: TDataSource;
    qryIssuesList: TADODataSet;
    procedure gvSalesIssuesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvSalesIssuesColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvSalesIssuesEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvSalesIssuesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvSalesIssuesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvFollowupKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvFollowupCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvFollowupColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvFollowupEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvFollowupEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbSalesIssuesAnsweredPropertiesEditValueChanged(Sender: TObject);
    procedure btnNotifySalesRepClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnNotifyCustomAppsClick(Sender: TObject);
    procedure gvSalesIssuesCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datSalesIssuesNewRecord(DataSet: TDataSet);
    procedure datFollowUpNewRecord(DataSet: TDataSet);
    procedure datSalesIssuesBeforePost(DataSet: TDataSet);
    procedure gvSalesIssuesSolutionPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure btnProjectSalesIssuesClick(Sender: TObject);
  private
    FJobID: integer;
    { Private declarations }
    procedure SendSQLEmail(lstRecipients: string; slBody, slAttachments: TStringList;
      sSubject: String);
    procedure SetJobID(const Value: integer);
  public
    { Public declarations }
    sJobNumFull, sTotalIssues, sPendingIssues : String;
    property JobID: integer read FJobID write SetJobID;
  end;

var
  frmSalesIssuesForm: TfrmSalesIssuesForm;

implementation

uses udmSalesIssues, ugasbinder, udmGasBinder, pctuserclass,
  ufrmSalesIssuesByProject, uGridOperations;

{$R *.dfm}

procedure TfrmSalesIssuesForm.acCancelExecute(Sender: TObject);
begin
  inherited;
  datJobInfo.Cancel;
  datSalesIssues.Cancel;
  datFollowup.Cancel;
end;

procedure TfrmSalesIssuesForm.acSaveExecute(Sender: TObject);
var
  sSQL1: String;
begin
  inherited;
  if datJobInfo.State in [dsEdit, dsinsert] then datJobInfo.Post;
  if datSalesIssues.State in [dsEdit, dsinsert] then datSalesIssues.Post;
  if datFollowup.State in [dsEdit, dsinsert] then datFollowup.Post;

  qryCounts.Close;
  qryCounts.Parameters.ParamByName('JobID').Value := FJobID;
  qryCounts.Open;

  sSql1 :=
    'UPDATE PCJobData '+
    '  SET Total_SalesIssues = '''+qryCounts.FieldByName('TotalCount').AsString+
      ''', Pending_SalesIssues = '''+qryCounts.FieldByName('PendingCount').AsString+''' '+
    'WHERE ID = '+IntToStr(FJobID)+' ';
  cmdUpdatePCJobData.CommandText := sSql1;
  cmdUpdatePCJobData.Execute;

  qryCounts.Close;

  Toolbar1.SetFocus;
  gvSalesIssues.OptionsView.DataRowHeight := 0;

//  sSql1 :=
//  ' UPDATE PCJobData SET Total_SalesIssues = '''+sTotalIssues+''' WHERE ID = '''+sJobID+''' ';
//  dmSalesIssues.ADOCommand1.CommandText := sSql1;
//  dmSalesIssues.ADOCommand1.Execute;
//
//  sSql1 := ' UPDATE PCJobData SET Pending_SalesIssues = '''+sPendingIssues+''' WHERE ID = '''+sJobID+''' ';
//  dmSalesIssues.ADOCommand1.CommandText := sSql1;
//  dmSalesIssues.ADOCommand1.Execute;
end;

procedure TfrmSalesIssuesForm.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    (datJobInfo.Active and (datJobInfo.State in [dsEdit, dsInsert])) or
    (datSalesIssues.Active and (datSalesIssues.State in [dsEdit, dsInsert])) or
    (datFollowUp.Active and (datFollowUp.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSalesIssuesForm.btnNotifyCustomAppsClick(Sender: TObject);
var
  slBody, slAttachments: TStringList;
  sRecipients, sSubject: String;
begin
  Screen.cursor := crSqlWait;

  if edPart.Text <> '' then
      sJobNumFull := edJobNum.Text + '-' + edPart.Text
    else
      sJobNumFull:= edJobNum.Text;

  //get custom app sales issue total counts for email
  with ADOQuery1 do
  begin
    Close;
    sql.Clear;
    sql.Add(
      'SELECT (COUNT(ID)) AS TotalCount '+
      'FROM Sales_Issues '+
      'WHERE JobID = '''+IntToStr(FJobID)+''' AND '+
      '  SalesIssuePurged IS NULL AND '+
      '  IssueCategory = ''07 - Custom Application Issues'' ') ;
    Open;
    sTotalIssues := FieldValues['TotalCount'];
  end;
  //get custom app sales issue pending counts for email
  with ADOQuery1 do
  begin
    Close;
    sql.Clear;
    sql.Add(
      'SELECT (COUNT(ID)) AS PendingCount '+
      'FROM Sales_Issues '+
      'WHERE JobID = '''+IntToStr(FJobID)+''' AND '+
      '  SolutionImplementedDate IS NULL AND '+
      '  SalesIssuePurged IS NULL AND '+
      '  IssueCategory = ''07 - Custom Application Issues'' ') ;
    Open;
    sPendingIssues := FieldValues['PendingCount'];
  end;

  sRecipients  := '';
  slBody       := TSTringList.Create;
  sSubject     := 'Custom App Sales Issues Notification for Job # ' + sJobNumFull;

  // Find email address of Sales Team
  with ADOQuery1 do
  begin
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM gasBinder.dbo.Users ');
    Sql.Add('WHERE ((UserInitials = '''+edSalesRep.Text+''') OR (CustomApps_Email = ''True'')) ');
    Open;
    while not EOF do
    begin
      sRecipients := sRecipients + FieldByName('email').AsString;
      Next;
    end;
  end;

  // body
  with slBody do
  begin
    Add('Custom App Sales Issue Information:'+'<br>');
    Add('<br>');
    Add('         Job # ' + sJobNumFull+'<br>');
    Add('     Job Name: ' + edJobName.Text+'<br>');
    Add(' Job Location: ' + edJobLocation.Text+'<br>');
    Add('<br>');
    Add('============================================================================='+'<br>');
    Add('<br>');
    Add(' Current # of Custom App Sales Issues: ' + sTotalIssues+'<br>');
    Add('<br>');
    Add(' Current Unresolved Custom App Issues: ' + sPendingIssues+'<br>');
    Add('<br>');
    Add('============================================================================='+'<br>');
    Add('<br>');
    Add('Green/Yellow Folder and Red Book will be returned to the sales team shortly.'+'<br>');
    Add('<br>');
    Add('============================================================================='+'<br>');
  end;  // with Body

  //attachments  NONE

//  SendgbEmail(slRecipients, slBody, slAttachments, sSubject);  // send email
  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);  // send email

  //post followup note
  with datFollowup do
  begin
    Insert;
    FieldValues['Contact']      := 'SYSTEM';
    FieldValues['Comments']     := 'Custom App eMail Notification Sent';
    FieldValues['TotalIssues']  := sTotalIssues;
    FieldValues['PendingIssues']:= sPendingIssues;
    Post;
  end;
//  with dmSalesIssues.qryFollowup do
//  begin
//    Insert;
//    FieldValues['LoggedInDate'] := Now;
//    FieldValues['LoggedInBy']   := gasBinder.UserID;
//    FieldValues['Contact']      := 'SYSTEM';
//    FieldValues['Comments']     := 'Custom App eMail Notification Sent';
//    FieldValues['JobID']        := sJobID;
//    FieldValues['TotalIssues']  := sTotalIssues;
//    FieldValues['PendingIssues']:= sPendingIssues;
//    Post;
//  end;

  Screen.cursor := crDefault;

//  FreeAndNil(slRecipients);
  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmSalesIssuesForm.btnNotifySalesRepClick(Sender: TObject);
var
  slBody, slAttachments: TStringList;
  sRecipients : String;
  sSubject: String;
begin
  Screen.Cursor := crSqlWait;

  if edPart.Text <> '' then
      sJobNumFull := edJobNum.Text + '-' + edPart.Text
    else
      sJobNumFull:= edJobNum.Text;

  //get sales issue total counts for email
  with ADOQuery1 do
  begin
    Close;
    sql.Clear;
    sql.Add(
      'SELECT (COUNT(ID)) AS TotalCount '+
      'FROM Sales_Issues '+
      'WHERE JobID = '''+IntToStr(FJobID)+''' AND '+
      '  SalesIssuePurged IS NULL');
    Open;
    sTotalIssues := FieldValues['TotalCount'];
  end;

  //get sales issue pending counts for email
  with ADOQuery1 do
  begin
    Close;
    sql.Clear;
    sql.Add(
      'SELECT (COUNT(ID)) AS PendingCount '+
      'FROM Sales_Issues '+
      'WHERE JobID = '''+IntToStr(FJobID)+''' AND '+
      '  SolutionImplementedDate IS NULL AND '+
      '  SalesIssuePurged IS NULL ') ;
    Open;
    sPendingIssues := FieldValues['PendingCount'];
  end;

  sRecipients  := '';
  slBody        := TSTringList.Create;
  sSubject      := 'Sales Issues Notification for Job # ' + sJobNumFull;

  // Find email address of Sales Team
  with dmgasBinder.qrySearch do
  begin
    sql.Clear;
    sql.Add('SELECT * FROM Users WHERE Status = ''ENABLED'' AND ((UserInitials = '''+edSalesRep.Text+''')) ');
    Open;
      while not EOF do
      begin
        sRecipients := sRecipients + dmgasBinder.qrySearch.FieldByName('email').AsString+';';
        Next;
      end;

  // Find email address of Sales Team
  with dmgasBinder.qrySearch do
  begin
    sql.Clear;
    sql.Add('SELECT * FROM Users WHERE Status = ''ENABLED'' AND ((UserInitials2 = '''+edSalesRep.Text+''')) ');
    Open;
      while not EOF do
      begin
        sRecipients := sRecipients + dmgasBinder.qrySearch.FieldByName('email').AsString+';';
        Next;
      end;
    end;
end;

  // body
  with slBody do
  begin
    Add('<br>');
    Add('Sales Issue Information:<br>');
    Add('<br>');
    Add('         Job # <b>' + sJobNumFull+'</b><br>');
    Add('     Job Name: <b>' + edJobName.Text+'</b><br>');
    Add(' Job Location: <b>' + edJobLocation.Text+'</b><br>');
    Add('<br>');
    Add('===================================================================='+'<br>');
    Add('<br>');
    Add(' Current # of Sales Issues: ' + sTotalIssues+'<br>');
    Add('<br>');
    Add(' Current Unresolved Issues: ' + sPendingIssues+'<br>');
    Add('<br>');
    Add('===================================================================='+'<br>');
    Add('<br>');
    Add('Green/Yellow Folder and Red Book will be returned to you shortly.'+'<br>');
    Add('<br>');
    Add('===================================================================='+'<br>');
  end;  // with Body

  //attachments  NONE
  slAttachments := TStringList.Create;

//  SendgbEmail(slRecipients, slBody, slAttachments, sSubject);  // send email
  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);

  //post followup note
  with datFollowUp do
  begin
    Insert;
    FieldValues['Contact']      := edSalesRep.Text;
    FieldValues['Comments']     := 'eMail Notification Sent';
    FieldValues['TotalIssues']  := sTotalIssues;
    FieldValues['PendingIssues']:= sPendingIssues;
    Post;
  end;

//  with dmSalesIssues.qryFollowup do
//  begin
//    Insert;
//    FieldValues['LoggedInDate'] := Now;
//    FieldValues['LoggedInBy']   := gasBinder.UserID;
//    FieldValues['Contact']      := edSalesRep.Text;
//    FieldValues['Comments']     := 'eMail Notification Sent';
//    FieldValues['JobID']        := sJobID;
//    FieldValues['TotalIssues']  := sTotalIssues;
//    FieldValues['PendingIssues']:= sPendingIssues;
//    Post;
//  end;
  Screen.cursor := crDefault;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmSalesIssuesForm.cbSalesIssuesAnsweredPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmSalesIssuesForm.btnProjectSalesIssuesClick(Sender: TObject);
var
  frmSalesIssuesByProject: TfrmSalesIssuesByProject;
begin
  inherited;
  frmSalesIssuesByProject := TfrmSalesIssuesByProject.Create(Self);
  try
    frmSalesIssuesByProject.ProjectID := datJobInfo.FieldByName('ProjectID').AsInteger;
    frmSalesIssuesByProject.ShowModal;
  finally
    frmSalesIssuesByProject.Release;
  end;
end;

procedure TfrmSalesIssuesForm.datFollowUpNewRecord(DataSet: TDataSet);
begin
  inherited;

  qryCounts.Close;
  qryCounts.Parameters.ParamByName('JobID').Value := FJobID;
  qryCounts.Open;

  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := gasBinder.UserID;
  DataSet.FieldByName('TotalIssues').AsString := qryCounts.FieldByName('TotalCount').AsString;
  DataSet.FieldByName('PendingIssues').AsString := qryCounts.FieldByName('PendingCount').AsString;

  qryCounts.Close;
end;

procedure TfrmSalesIssuesForm.datSalesIssuesBeforePost(DataSet: TDataSet);
begin
  inherited;
  if Length(DataSet.FieldByName('RoomNum').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Room #'' field.', mtError, [mbOK],0);
    Abort;
  end;

  if Length(DataSet.FieldByName('RoomName').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Room Name'' field.', mtError, [mbOK],0);
    Abort;
  end;

  if Length(DataSet.FieldByName('IssueCategory').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Category'' field.', mtError, [mbOK],0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Description').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Description'' field.', mtError, [mbOK],0);
    Abort;
  end;

//  if Length(DataSet.FieldByName('Solution').AsString) > 0 then
//  begin
//    if  DataSet.FieldByName('SolutionLoggedInDate').IsNull then
//    begin
//      DataSet.FieldByName('SolutionLoggedInDate').AsDateTime := Now;
//      DataSet.FieldByName('SolutionLoggedInBy').AsString := gasBinder.UserID;
//    end;
//  end;
end;

procedure TfrmSalesIssuesForm.datSalesIssuesNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('IssueLoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('IssueLoggedInBy').AsString := gasBinder.UserID;
end;

procedure TfrmSalesIssuesForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
var
  sSql1 : String;
begin
  inherited;
  //get sales issue total counts for email
  with ADOQuery1 do
  begin
    Close;
    sql.Clear;
    sql.Add(' SELECT (COUNT(ID)) AS TotalCount From Sales_Issues WHERE JobID = '''+IntToStr(FJobID)+''' and SalesIssuePurged IS NULL') ;
    Open;
    sTotalIssues := FieldValues['TotalCount'];
  end;

  //get sales issue pending counts for email
  with ADOQuery1 do
  begin
    Close;
    sql.Clear;
    sql.Add(' SELECT (COUNT(ID)) AS PendingCount From Sales_Issues WHERE JobID = '''+IntToStr(FJobID)+''' AND SolutionImplementedDate IS NULL and SalesIssuePurged IS NULL ') ;
    Open;
    sPendingIssues := FieldValues['PendingCount'];
  end;


  if (datJobInfo.State in [dsEdit, dsinsert]) or
      (datSalesIssues.State in [dsEdit, dsinsert]) or
       (datFollowup.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datJobInfo.State in [dsEdit, dsinsert] then datJobInfo.Post;
      if datSalesIssues.State in [dsEdit, dsinsert] then datSalesIssues.Post;
      if datFollowup.State in [dsEdit, dsinsert] then datFollowUp.Post;

      sSql1 :=
        'UPDATE PCJobData '+
        '  SET Total_SalesIssues = '''+sTotalIssues+''', Pending_SalesIssues = '''+sPendingIssues+''' '+
        'WHERE ID = '+IntToStr(FJobID)+' ';
      cmdUpdatePCJobData.CommandText := sSql1;
      cmdUpdatePCJobData.Execute;
    end;
  end;
end;

procedure TfrmSalesIssuesForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.1x';
  inherited;
end;

procedure TfrmSalesIssuesForm.FormShow(Sender: TObject);
var
  sJobName : string;
begin
  inherited;
  Toolbar1.SetFocus;

  qryTasks.Close;
  qryTasks.Open;

  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  datJobInfo.Open;

  datSalesIssues.Close;
  datSalesIssues.Parameters.ParamByName('JobID').Value := FJobID;
  datSalesIssues.Open;

  datFollowUp.Close;
  datFollowUp.Parameters.ParamByName('JobID').Value := FJobID;
  datFollowUp.Open;

  qryIssuesList.Close;
  qryIssuesList.Parameters.ParamByName('ProjectID').Value := datJobInfo.FieldByName('ProjectID').AsInteger;
  qryIssuesList.Open();

  with gvSalesIssues.DataController.Filter do
  begin
    Root.Clear;
    Root.BoolOperatorKind := fboAND;
    Root.AddItem(gvSalesIssuesSalesIssuePurged, foEqual, NULL, 'Blank');
    Active := True;
  end;

  if edPart.Text <> '' then
    sJobNumFull := edJobNum.Text + '-' + edPart.Text
  else
    sJobNumFull:= edJobNum.Text;

  sJobName := datJobInfo.FieldByName('Job_Name').AsString;

  if (pctUser.GroupID = 4) or (pctUser.SecLvl = 111) then
  begin
    btnNotifySalesRep.Enabled := True;
    btnNotifyCustomApps.Enabled := True;
  end;
  PCTExpandAll1.Click;

  SaveGridtoRegistry(gvSalesIssues);

  dxComponentPrinter1Link1.ReportTitle.Text := 'Sales Issues for Job # ' +sJobNumFull + '  (' +sJobName +')' ;
end;

procedure TfrmSalesIssuesForm.gvFollowupCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
    if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmSalesIssuesForm.gvFollowupColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmSalesIssuesForm.gvFollowupEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if sender.Controller.SelectedRecordCount <> 0 then AAllow:= False;
end;

procedure TfrmSalesIssuesForm.gvFollowupEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmSalesIssuesForm.gvFollowupKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if gvFollowup.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmSalesIssuesForm.gvSalesIssuesCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
    if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmSalesIssuesForm.gvSalesIssuesColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmSalesIssuesForm.gvSalesIssuesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSalesIssuesForm.gvSalesIssuesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((pctuserclass.pctUser.GroupID = 4) OR (pctuserclass.pctUser.SecLvl = 111)) then AAllow := True;

  if (sender.Controller.SelectedRecordCount <> 0) then AAllow := True;

  if (sender.Controller.SelectedRecordCount = 0) then AAllow := True;

  if (sender.Controller.SelectedRecordCount <> 0) and
      (AItem = gvSalesIssuesSolutionLoggedInDate) then AAllow := True;


  //Resize new row for Description entries
  if (gvSalesIssues.Controller.SelectedRecordCount = 0) AND
     (AItem = gvSalesIssuesDescription) then
  begin
     AAllow := True;
    gvSalesIssues.OptionsView.DataRowHeight := 75;
  end;

  if ((AItem = gvSalesIssuesIssueLoggedInBy) or
      (AItem = gvSalesIssuesIssueLoggedInDate)) then AAllow := False else AAllow := True;
end;

procedure TfrmSalesIssuesForm.gvSalesIssuesEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmSalesIssuesForm.gvSalesIssuesKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvSalesIssues.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmSalesIssuesForm.gvSalesIssuesSolutionPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  gvSalesIssues.DataController.DataSet.FieldValues['Solution'] := DisplayValue;
  gvSalesIssues.DataController.DataSet.FieldValues['SolutionLoggedInDate'] := Now;
  gvSalesIssues.DataController.DataSet.FieldValues['SolutionLoggedInBy'] := gasBinder.UserID;
end;

procedure TfrmSalesIssuesForm.SendSQLEmail(lstRecipients: string; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmSalesIssuesForm.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

end.
