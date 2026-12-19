unit ufrmHelpDeskDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxGraphics,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxDropDownEdit, cxDBEdit,
  StdCtrls, DBCtrls, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxCalendar, JvExExtCtrls, JvExtComponent, JvCaptionPanel, ToolWin, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, cxMemo, cxCheckBox,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, PCTPageSetup,
  PCTPrintPreview, PCTPrint, dxPSCore, dxPSContainerLnk, Buttons,
  JvDialogs, ShellAPI, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, cxDrawTextUtils, dxPSPrVwStd,dxPScxPageControlProducer,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPSLbxLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, cxBlobEdit, System.StrUtils,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxDateRanges,
  dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon, System.Actions,
  Vcl.ActnList, System.UITypes, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxImageComboBox;

type
  TfrmHelpDeskDEF = class(TForm)
    pnlRequest: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    Label14: TLabel;
    pnlFollowUp: TJvCaptionPanel;
    tvFollowUp: TcxGridDBTableView;
    lvFollowUp: TcxGridLevel;
    grdFollowUp: TcxGrid;
    tvFollowUpID: TcxGridDBColumn;
    tvFollowUpLoggedInBy: TcxGridDBColumn;
    tvFollowUpLoggedInDate: TcxGridDBColumn;
    tvFollowUpComments: TcxGridDBColumn;
    tvFollowUpFollowUpDate: TcxGridDBColumn;
    tvFollowUpContact: TcxGridDBColumn;
    memResolution: TcxDBMemo;
    JvCaptionPanel4: TJvCaptionPanel;
    Label4: TLabel;
    Label9: TLabel;
    Label15: TLabel;
    Label8: TLabel;
    Label16: TLabel;
    cbEmailNotifyAssignee: TcxCheckBox;
    lblRequestedBy: TLabel;
    Label1: TLabel;
    memDescription: TcxDBMemo;
    Label3: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    cbRequestedDate: TcxDBDateEdit;
    cbAssignedDate: TcxDBDateEdit;
    cbClosedDate: TcxDBDateEdit;
    Label11: TLabel;
    Label17: TLabel;
    cbProcessedDate: TcxDBDateEdit;
    Label18: TLabel;
    cbNotifyRequestor: TcxCheckBox;
    Label2: TLabel;
    edTaskTime: TcxDBTextEdit;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    Label5: TLabel;
    lbFileList: TListBox;
    btnRFAadd: TBitBtn;
    btnRFAremove: TBitBtn;
    JvOpenDialog1: TJvOpenDialog;
    cbProject: TcxDBCheckBox;
    Label6: TLabel;
    cbAssignedAcknowledged: TcxDBCheckBox;
    dsHelpdesk: TDataSource;
    ActionList1: TActionList;
    dsFollowUps: TDataSource;
    acSave: TAction;
    acCancel: TAction;
    cbRequestedBy: TcxDBLookupComboBox;
    dsRequestedBy: TDataSource;
    cbType: TcxDBLookupComboBox;
    dsType: TDataSource;
    cbCategory: TcxDBLookupComboBox;
    dsSubCategory: TDataSource;
    dsRating: TDataSource;
    cbRating: TcxDBLookupComboBox;
    dsAssignedTo: TDataSource;
    cbAssignedTo: TcxDBLookupComboBox;
    edtAssignedBy: TcxDBTextEdit;
    dsProcessedBy: TDataSource;
    cbProcessedBy: TcxDBLookupComboBox;
    cbClosedBy: TcxDBLookupComboBox;
    dsClosedBy: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnUnAssign: TButton;
    dsIssueTypes: TDataSource;
    Label7: TLabel;
    cbIssueTypeID: TcxDBLookupComboBox;
    dsKPICate: TDataSource;
    Label10: TLabel;
    cbKPICategoryID: TcxDBLookupComboBox;
    qryRequestedBy: TFDQuery;
    datHelpdesk: TFDQuery;
    datFollowUps: TFDQuery;
    qryKPICate: TFDQuery;
    qryType: TFDQuery;
    qryRating: TFDQuery;
    qrySubCategory: TFDQuery;
    qryProcessedBy: TFDQuery;
    qryAssignedTo: TFDQuery;
    qryClosedBy: TFDQuery;
    qryIssueTypes: TFDQuery;
    spSendSQLEmail: TFDStoredProc;
    updLinks: TFDCommand;
    tvFollowUpFollowUpTypeID: TcxGridDBColumn;
    btnSeatingChart: TButton;
    Label19: TLabel;
    edtUserApproved: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure tvFollowUpKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvFollowUpCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvFollowUpEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    function VarNullToString(varValue: Variant):String;
    procedure SendEmail;
    procedure SendEmailRequestor;
    procedure cbEmailNotifyAssigneePropertiesEditValueChanged(Sender: TObject);
    procedure cbProcessByEnter(Sender: TObject);
    procedure gvReleasesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvReleasesCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvReleasesColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure btnRFAaddClick(Sender: TObject);
    procedure btnRFAremoveClick(Sender: TObject);
    procedure CopyToFolder(stTopFolder: String; Files: TListBox);
    procedure FormDestroy(Sender: TObject);
    procedure memDescriptionDblClick(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datFollowUpsBeforePost(DataSet: TDataSet);
    procedure datFollowUpsNewRecord(DataSet: TDataSet);
    procedure datHelpdeskBeforePost(DataSet: TDataSet);
    procedure datHelpdeskNewRecord(DataSet: TDataSet);
    procedure datHelpdeskAfterPost(DataSet: TDataSet);
    procedure cbProcessedByEnter(Sender: TObject);
    procedure cbProcessedByPropertiesEditValueChanged(Sender: TObject);
    procedure cbClosedByEnter(Sender: TObject);
    procedure cbClosedByPropertiesEditValueChanged(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datFollowUpsAfterOpen(DataSet: TDataSet);
    procedure datItemsNewRecord(DataSet: TDataSet);
    procedure cbTypePropertiesChange(Sender: TObject);
    procedure cbAssignedToPropertiesCloseUp(Sender: TObject);
    procedure btnUnAssignClick(Sender: TObject);
    procedure datHelpdeskAfterOpen(DataSet: TDataSet);
    procedure cxDBDateEdit1PropertiesEditValueChanged(Sender: TObject);
    procedure btnSeatingChartClick(Sender: TObject);
  private
    { Private declarations }
    FHelpdeskID: integer;
    FUserID: String;
    FNewHelpdeskTicket: Boolean;
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
    procedure CopyFile(SourceName, TargetName : String);
    procedure LaunchBiggerMemo(aMemo: TcxDBMemo);
    procedure SetHelpdeskID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure SendHelpdeskEmail;
  protected
    procedure WMDropFiles(var Msg: TMessage); message WM_DROPFILES;
  public
    { Public declarations }
    property HelpdeskID: integer read FHelpdeskID write SetHelpdeskID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmHelpDeskDEF: TfrmHelpDeskDEF;

implementation

uses
  udmHelpDesk, uGasBinder, udmGasBinder, ufrmMemo, ufrmShowEmailInfo,
  ufrmSeatingChart;

{$R *.dfm}

procedure TfrmHelpDeskDEF.acCancelExecute(Sender: TObject);
begin
  datHelpdesk.Cancel;
  datFollowUps.Cancel;
end;

procedure TfrmHelpDeskDEF.acSaveExecute(Sender: TObject);
var
  stTopFolder: String;
begin
  if datHelpdesk.State in [dsEdit, dsInsert] then datHelpdesk.Post;
  if datFollowUps.State in [dsEdit, dsInsert] then datFollowUps.Post;

  if lbFileList.Count > 0 then
  begin
    stTopFolder := '\\PCT-FS1\HelpDesk-Attachments';

    stTopFolder := stTopFolder + '\' + IntToStr(FHelpdeskID);
    if not DirectoryExists(stTopFolder) then CreateDir(stTopFolder);
    CopyToFolder(stTopFolder, lbFileList);

    updLinks.ParamByName('Files').AsString := stTopFolder;
    updLinks.ParamByName('HelpDeskID').AsInteger := FHelpdeskID;
    updLinks.Execute();
  end;
  if cbEmailNotifyAssignee.Checked = TRUE then SendEmail;
  if cbNotifyRequestor.Checked = TRUE then SendEmailRequestor;
  SendHelpdeskEmail;
end;

procedure TfrmHelpDeskDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datHelpdesk.Active and (datHelpdesk.State in [dsEdit, dsInsert])) or
      (datFollowUps.Active and (datFollowUps.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmHelpDeskDEF.CopyFile(SourceName, TargetName: String);
var
  Stream1, Stream2 : TFileStream;
begin
  Stream1 := TFileStream.Create(SourceName, fmOpenRead);
  try
    Stream2 := TFileStream.Create(TargetName, fmOpenWrite or fmCreate);
      try
        Stream2.CopyFrom(Stream1, Stream1.Size);
      finally
        Stream2.Free;
      end;
  finally
    Stream1.Free;
  end;
end;

procedure TfrmHelpDeskDEF.CopyToFolder(stTopFolder: String; Files: TListBox);
var
  I: Integer;
begin
  Application.ProcessMessages;
  for I := 0 to Files.Count - 1 do
  begin
    CopyFile(Files.Items[i],stTopFolder+'\'+ExtractFileName(Files.Items[i]));
  end;
end;

procedure TfrmHelpDeskDEF.cxDBDateEdit1PropertiesEditValueChanged(
  Sender: TObject);
begin
  cbClosedDate.EditValue := Now;
  if cbClosedBy.Text = '' then cbClosedDate.EditValue := '';

end;

procedure TfrmHelpDeskDEF.cbClosedByEnter(Sender: TObject);
begin
  if cbProcessedBy.Text = '' then
  begin
    MessageDlg('You must process the ticket '+#13+#10+
               ' before closing it out.', mtError, [mbOK], 0);
    cbProcessedBy.SetFocus;
    Abort;
  end;
end;

procedure TfrmHelpDeskDEF.cbClosedByPropertiesEditValueChanged(Sender: TObject);
begin
  cbClosedDate.EditValue := Now;
  if cbClosedBy.Text = '' then cbClosedDate.EditValue := '';
  if cbClosedBy.Text <> '' then cbNotifyRequestor.Checked := true;
end;

procedure TfrmHelpDeskDEF.cbProcessedByEnter(Sender: TObject);
begin
  if cbAssignedTo.Text = '' then
  begin
    MessageDlg('You must assign the ticket '+#13+#10+
               ' before processsing it.', mtError, [mbOK], 0);
    cbAssignedTo.SetFocus;
    Abort;
  end;
end;

procedure TfrmHelpDeskDEF.cbProcessedByPropertiesEditValueChanged(
  Sender: TObject);
begin
  cbProcessedDate.EditValue := Now;
end;

procedure TfrmHelpDeskDEF.cbTypePropertiesChange(Sender: TObject);
begin
  qrySubCategory.Filter := 'Type = '+QuotedStr(cbType.Text);
end;

procedure TfrmHelpDeskDEF.datFollowUpsAfterOpen(DataSet: TDataSet);
begin
  pnlFollowUp.Enabled := True;
end;

procedure TfrmHelpDeskDEF.datFollowUpsBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Comments').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Comments'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
    Abort;
  end;

  if DataSet.FieldByName('FollowupDate').IsNull then
  begin
    MessageDlg('Please fill in the ''Follow-up Date'' field before posting a new ' +
                   'follow-up record.', mtError, [mbOK],0);
    Abort;
  end;
end;

procedure TfrmHelpDeskDEF.datFollowUpsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('HelpdeskID').AsInteger := FHelpdeskID;
  DataSet.FieldByName('Helpdesk_ID').AsInteger := FHelpdeskID;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('FollowUpTypeID').AsInteger := 0;
end;

procedure TfrmHelpDeskDEF.datHelpdeskAfterOpen(DataSet: TDataSet);
begin
  FNewHelpdeskTicket := DataSet.RecordCount = 0;
end;

procedure TfrmHelpDeskDEF.datHelpdeskAfterPost(DataSet: TDataSet);
begin
  FHelpdeskID := DataSet.FieldByName('ID').AsInteger;
  if not(DataSet.FieldByName('CloseDate').IsNull) then
  begin

  end;

end;

procedure TfrmHelpDeskDEF.datHelpdeskBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Description').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Description'' field.', mtError, [mbOK],0);
    memDescription.SetFocus;
    Abort;
  end;

  //check for required fields before posting
  if Length(DataSet.FieldByName('Type').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Main Category'' field.', mtError, [mbOK],0);
    Abort;
  end;

  //Check for task time field.
  if Length(DataSet.FieldByName('ClosedBy').AsString ) > 0 then
  begin
    if DataSet.FieldByName('TimeSpent').AsFloat = 0 then
    begin
      MessageDlg('Please enter task time '+#13+#10+
                 ' before closing the ticket.', mtError, [mbOK], 0);
      edTaskTime.SetFocus;
      Abort;
    end;
  end;

  if Length(DataSet.FieldByName('ClosedBy').AsString ) > 0 then
  begin
    if Length(DataSet.FieldByName('Resolution').AsString ) = 0 then
    begin
      MessageDlg('Please fill in the ''Resolution'' field.', mtError, [mbOK],0);
      Abort;
    end;
  end;
end;

procedure TfrmHelpDeskDEF.datHelpdeskNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('RequestedDate').AsDateTime := Now;
end;

procedure TfrmHelpDeskDEF.datItemsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('HelpdeskID').AsInteger := FHelpdeskID;
  DataSet.FieldByName('AssignedDate').AsDateTime := Now;
end;

procedure TfrmHelpDeskDEF.btnRFAaddClick(Sender: TObject);
var
  i : Integer;
begin
  if JvOpenDialog1.Execute then
  begin
    for I := 0 to JvOpenDialog1.Files.Count - 1 do
    begin
      if TComponent(Sender).Name = 'btnRFAadd' then
        lbFileList.AddItem(JvOpenDialog1.Files[i], nil)
    end;
    JvOpenDialog1.Files.Clear;
  end;
end;

procedure TfrmHelpDeskDEF.btnRFAremoveClick(Sender: TObject);
begin
  if TComponent(Sender).Name = 'btnRFAremove' then
    lbFileList.DeleteSelected
end;

procedure TfrmHelpDeskDEF.btnSeatingChartClick(Sender: TObject);
var
  frmSeatingChart: TfrmSeatingChart;
begin
  frmSeatingChart := TfrmSeatingChart.Create(Self);
  try
    frmSeatingChart.Empolyee := datHelpdesk.FieldByName('LoggedInBy').AsString;
    frmSeatingChart.ShowModal;
  finally
    frmSeatingChart.Release;
  end;
end;

procedure TfrmHelpDeskDEF.btnUnAssignClick(Sender: TObject);
begin
  if (MessageDlg('Un-Assign this Helpdesk Ticket?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    if not(datHelpdesk.State in [dsInsert, dsEdit]) then datHelpdesk.Edit;
    datHelpdesk.FieldByName('AssignedBy').Clear;
    datHelpdesk.FieldByName('AssignedDate').Clear;
    datHelpdesk.FieldByName('AssignedTo').Clear;
  end;
end;

procedure TfrmHelpDeskDEF.SendEmail;
var
  slBody, slAttachments: TStringList;
  sRecipients, sSubject: String;
begin
  sRecipients   := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject      := 'New Help Desk Request from:' + Copy(cbRequestedBy.Text, 1, 30);

  // recipients
  with dmgasBinder.qrySearch1 do begin
    sql.Clear;
    sql.Add('Select * from Users where FullName = ''' + cbAssignedTo.Text + ''' ');
    Open;
    if RecordCount > 0 then
      sRecipients := sRecipients+dmgasBinder.qrySearch1.FieldByName('email').AsString+';'
    else
    begin
      FreeAndNil(slBody);
      FreeAndNil(slAttachments);
      exit;  // no email address for recepient
    end
  end;

  // body
  with slBody do begin
    Add('A New Help Desk Ticket has been submitted for: ' + cbRequestedBy.Text+'<br>');
    Add('<br>');
    Add('Ticket Information:'+'<br>');
    Add('<br>');
    Add('Description: ' + memDescription.Text+'<br>');
    Add('<br>');
    Add('====================================================================');
  end;  // with Body

  if ContainsText(dmGasBinder.sServer,'SQLPROD') then
  begin
    SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);
  end
  else
  begin
  end;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmHelpDeskDEF.SendEmailRequestor;
var
  sRecipients: String;
  slBody, slAttachments: TStringList;
  sSubject, sLinkFile: String;
  LinkFile: TextFile;
begin
  sRecipients   := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject      := 'Help Desk Request Resolution Update';

  // recipients
  with dmgasBinder.qrySearch1 do
  begin
    sql.Clear;
    sql.Add('Select * from Users where FullName = ''' + cbRequestedBy.Text + ''' ');
    Open;
    if RecordCount > 0 then
      sRecipients := dmgasBinder.qrySearch1.FieldByName('email').AsString+';'
    else
    begin
      FreeAndNil(slAttachments);
      FreeAndNil(slBody);
      exit;  // no email address for recepient
    end
  end;

  sLinkFile := '\\PCT-FS1\HelpDesk-Attachments\Links\'+IntToStr(FHelpdeskID)+'.pcthapr';
  AssignFile(LinkFile, sLinkFile);
  Rewrite(LinkFile);
  CloseFile(LinkFile);

  // body
  with slBody do
  begin
    Add('Your Help Desk Request has been closed with the following notes:'+'<br>');
    Add('<br>');
    Add('Ticket Information:'+'<br>');
    Add('    Ticket # ' + IntToStr(FHelpdeskID)+'<br>');
    Add('<br>');
    Add('Description: ' + memDescription.Text+'<br>');
    Add('<br>');
    Add('Resolution : ' + memResolution.Text+'<br>');
    Add('<br>');
    Add('Closed By  : ' + cbClosedBy.Text+'<br>');
    Add('<br>');
    Add('<a href="'+sLinkFile+'">Was this Issue Resolved?</a>'+'<br>');
    Add('<br>');
    Add('====================================================================');
  end;  // with Body

  // attachments NONE

//  if ContainsText(dmGasBinder.sServer,'SQLPROD') then
//  begin
    SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);
//  end
//  else
//  begin
//  end;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmHelpDeskDEF.SendHelpdeskEmail;
var
  sSubject, sRecipients : String;
  slBody, slAttachments: TStringList;
  frmShowEmailInfo: TfrmShowEmailInfo;
begin
  if not(FNewHelpdeskTicket) then exit;

  sRecipients  := '';
  slAttachments := TStringList.Create;
  slBody        := TStringList.Create;
  sSubject      := 'New Help Desk Request from:' + Copy(cbRequestedBy.Text, 1, 30);

  sRecipients := 'helpdesk@4pct.com;';
  // body
  with slBody do begin
    Add('A New Help Desk Ticket has been submitted for: ' + cbRequestedBy.Text+'<br>');
    Add('<br>');
    Add('Ticket Information:'+'<br>');
    Add('      Ticket # ' + IntToStr(FHelpdeskID)+'<br>');
    Add('    Severity # ' + cbRating.Text+'<br>');
    Add('Description: ' + memDescription.Text+'<br>');
    Add('<br>');
//    if lbFileList.Count > 0 then
//      Add('Link to Files: ' + sTopFolder+'<br>');
    Add('====================================================================');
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

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);


end;

procedure TfrmHelpDeskDEF.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmHelpDeskDEF.SetHelpdeskID(const Value: integer);
begin
  FHelpdeskID := Value;
end;

procedure TfrmHelpDeskDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmHelpDeskDEF.cbAssignedToPropertiesCloseUp(Sender: TObject);
begin
  edtAssignedBy.Text := gasBinder.UserID;
  if Length(edtAssignedBy.Text) > 0 then
    cbAssignedDate.EditValue := Now
  else
    cbAssignedDate.Clear;

  cbEmailNotifyAssignee.Checked := True;
end;

procedure TfrmHelpDeskDEF.cbEmailNotifyAssigneePropertiesEditValueChanged(
  Sender: TObject);
begin
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmHelpDeskDEF.cbProcessByEnter(Sender: TObject);
begin
  if cbAssignedTo.Text = '' then
  begin
    MessageDlg('You must assign the ticket '+#13+#10+
               ' before processing it.', mtError, [mbOK], 0);
    cbAssignedTo.SetFocus;
    Abort;
  end;
end;

function TfrmHelpDeskDEF.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmHelpDeskDEF.WMDropFiles(var Msg: TMessage);
var
  hDrop: THandle;
  FileCount: Integer;
  NameLen: Integer;
  I: Integer;
  S: string;
begin
  hDrop:= Msg.wParam;
  FileCount:= DragQueryFile (hDrop , $FFFFFFFF, nil, 0);

  for I:= 0 to FileCount - 1 do begin
    NameLen:= DragQueryFile(hDrop, I, nil, 0) + 1;
    SetLength(S, NameLen);
    DragQueryFile(hDrop, I, Pointer(S), NameLen);

    lbFileList.Items.Add (S);
  end;

  DragFinish(hDrop);
end;

procedure TfrmHelpDeskDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datHelpdesk.State in dsEditModes) or
      (datFollowUps.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datHelpdesk.State in dsEditModes then datHelpdesk.Post;
      if datFollowUps.State in dsEditModes then datFollowUps.Post;
    end;
  end;
end;

procedure TfrmHelpDeskDEF.FormDestroy(Sender: TObject);
begin
  DragAcceptFiles(Handle, False);
end;

procedure TfrmHelpDeskDEF.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  dxComponentPrinter1Link1.ReportTitleText := 'Ticket # '+ IntToStr(FHelpdeskID);

  qryRequestedBy.Close;
  qryType.Close;
  qrySubCategory.Close;
  qryRating.Close;
  qryAssignedTo.Close;
  qryProcessedBy.Close;
  qryClosedBy.Close;
  qryIssueTypes.Close;
  qryKPICate.Close;

  qryRequestedBy.Open;
  qryType.Open;
  qrySubCategory.Open;
  qryRating.Open;
  qryAssignedTo.Open;
  qryProcessedBy.Open;
  qryClosedBy.Open;
  qryIssueTypes.Open;
  qryKPICate.Open;

  datHelpdesk.Close;
  datHelpdesk.ParamByName('HelpdeskID').AsInteger := FHelpdeskID;
  datHelpdesk.Open;

  datFollowUps.Close;
  if FHelpdeskID <> 0 then
  begin
    datFollowUps.ParamByName('HelpdeskID').AsInteger := FHelpdeskID;
    datFollowUps.Open;
  end;

  if cbRequestedBy.Text <> '' then cbRequestedBy.Enabled := False else cbRequestedBy.Enabled := True;

  cbEmailNotifyAssignee.Checked := False;
  cbNotifyRequestor.Checked := False;

//  dmHelpDesk.qryAppNameLookup.Open;

  if FHelpdeskID > 0 then Self.Caption := Self.Caption + '    Ticket#: '+ IntToStr(FHelpdeskID);
end;

procedure TfrmHelpDeskDEF.tvFollowUpCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmHelpDeskDEF.tvFollowUpColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmHelpDeskDEF.tvFollowUpEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if tvFollowUp.Controller.SelectedRowCount <> 0 then
  begin
    if AItem <> tvFollowUpComments then AAllow:= False;
  end;
end;

procedure TfrmHelpDeskDEF.tvFollowUpEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmHelpDeskDEF.tvFollowUpKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvFollowUp.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmHelpDeskDEF.gvReleasesCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmHelpDeskDEF.gvReleasesColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmHelpDeskDEF.gvReleasesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if (sender.Controller.SelectedRecordCount <> 0) then AAllow := False;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmHelpDeskDEF.LaunchBiggerMemo(aMemo: TcxDBMemo);
var
  frmMemo: TFrmMemo;
  before: TStrings;
begin
  Screen.Cursor := crHourGlass;
  try
    before := aMemo.Lines;
    frmMemo := TfrmMemo.Create(Self);
    frmMemo.Text := before;
    if frmMemo.ShowModal = mrOK then
    begin
      aMemo.Lines := frmMemo.Text;
    end
    else
    begin

    end;
  finally
    frmMemo.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmHelpDeskDEF.memDescriptionDblClick(Sender: TObject);
begin
  LaunchBiggerMemo((Sender as TcxDBMemo));
end;

end.



