unit ufrmHelpDeskRequest;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxGraphics,
  cxCheckBox, cxDropDownEdit, cxDBEdit, cxMemo, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxCalendar, StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, ToolWin, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, DB, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  PCTExpandAll, PCTCollapseAll, Buttons, JvDialogs, cxHyperLinkEdit,
  IdSMTP, IdMessage, IdAttachment, JvMail, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxDateRanges,
  System.IOUtils, Data.Win.ADODB, System.UITypes, dxScrollbarAnnotations,
  Vcl.AppEvnts, System.Actions, Vcl.ActnList, System.StrUtils, dxBarBuiltInMenu,
  cxPC, dxSpellCheckerCore, dxSpellChecker, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Win.Registry, Winapi.shlobj,
  WinApi.ShellAPI;

type
  TListBox = class(StdCtrls.TListBox)
  protected
    procedure WMDropFiles(var Message: TWMDropFiles); message WM_DROPFILES;
    procedure CreateWnd; override;
    procedure DestroyWnd; override;
  end;

type
  TfrmHelpDeskRequest = class(TPCTSecureForm)
    JvOpenDialog1: TJvOpenDialog;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton5: TToolButton;
    btnDeviceReq: TToolButton;
    ToolButton7: TToolButton;
    btnNewHire: TButton;
    btnMove: TButton;
    dsHelpDesk: TDataSource;
    dsHistory: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsRequestBy: TDataSource;
    dsRating: TDataSource;
    cxPageControl1: TcxPageControl;
    tsRequests: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    pnlRequests: TJvCaptionPanel;
    GroupBox1: TGroupBox;
    lblRequestedBy: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    memDescription: TcxDBMemo;
    lbFileList: TListBox;
    btnRFAadd: TBitBtn;
    btnRFAremove: TBitBtn;
    cbRequestedBy: TcxDBLookupComboBox;
    cbRating: TcxDBLookupComboBox;
    edtRequestDate: TcxDBDateEdit;
    pnlHistory: TJvCaptionPanel;
    grdHistory: TcxGrid;
    tvHistory: TcxGridDBTableView;
    tvHistoryID: TcxGridDBColumn;
    tvHistoryRequestedBy: TcxGridDBColumn;
    tvHistoryRequestedDate: TcxGridDBColumn;
    tvHistoryDescription: TcxGridDBColumn;
    tvHistoryType: TcxGridDBColumn;
    tvHistoryCategory: TcxGridDBColumn;
    tvHistoryRating: TcxGridDBColumn;
    tvHistoryLinkToFiles: TcxGridDBColumn;
    tvHistoryAssignedTo: TcxGridDBColumn;
    tvHistoryCloseDate: TcxGridDBColumn;
    tvHistoryClosedBy: TcxGridDBColumn;
    tvHistoryResolution: TcxGridDBColumn;
    tvHistoryStage: TcxGridDBColumn;
    tvHistoryProcessedDate: TcxGridDBColumn;
    tvHistoryProcessedBy: TcxGridDBColumn;
    lvHistory: TcxGridLevel;
    ToolBar2: TToolBar;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnAlerts: TButton;
    dxSpellChecker1: TdxSpellChecker;
    Label5: TLabel;
    cbIssueTypeID: TcxDBLookupComboBox;
    dsIssueTypes: TDataSource;
    datHelpdesk: TFDQuery;
    qryFullName: TFDQuery;
    qryIssueTypes: TFDQuery;
    qryRating: TFDQuery;
    qryRequestBy: TFDQuery;
    qryHistory: TFDQuery;
    updLinkToFiles: TFDCommand;
    spSendSQLEmail: TFDStoredProc;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SendEmail;
    procedure memDescriptionPropertiesChange(Sender: TObject);
    procedure btnDeviceReqClick(Sender: TObject);
    procedure btnRFAaddClick(Sender: TObject);
    procedure btnRFAremoveClick(Sender: TObject);
    procedure CopyToFolder(stTopFolder: String; Files: TListBox);
    procedure tvHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvHistoryLinkToFilesGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
    procedure btnMoveClick(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datHelpdeskNewRecord(DataSet: TDataSet);
    procedure datHelpdeskAfterPost(DataSet: TDataSet);
    procedure datHelpdeskBeforePost(DataSet: TDataSet);
    procedure btnNewHireClick(Sender: TObject);
    procedure btnAlertsClick(Sender: TObject);
  private
    FRequestedBy, sTopFolder: String;
    FHelpdeskID: integer;
    procedure SetHelpdeskID(const Value: integer);
    procedure RegisterFileType(FileExt: String; FileTypeDescription: String;
      ICONResourceFileFullPath: String;
      ApplicationFullPath: String;
      OnlyForCurrentUser: boolean = true);
    { Private declarations }
  public
    { Public declarations }
    property HelpdeskID: integer read FHelpdeskID write SetHelpdeskID;
  end;

var
  frmHelpDeskRequest: TfrmHelpDeskRequest;

implementation

uses udmGasBinder, udmHelpDeskRequest, uGasBinder, ufrmHelpDeskMove,
  ufrmHelpDeskDeviceReq, ufrmHelpDeskNew, ufrmAlerts, ufrmShowEmailInfo;

{$R *.dfm}

procedure TfrmHelpDeskRequest.acCancelExecute(Sender: TObject);
begin
  inherited;
  datHelpdesk.Cancel;
  lbFileList.Items.Clear;
end;

procedure TfrmHelpDeskRequest.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datHelpdesk.State in [dsEdit, dsInsert] then datHelpdesk.Post;

  qryHistory.Close;
  qryHistory.Open;

  Close;
end;

procedure TfrmHelpDeskRequest.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datHelpdesk.Active and (datHelpdesk.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmHelpDeskRequest.btnAlertsClick(Sender: TObject);
var
  frmAlerts: TfrmAlerts;
begin
  inherited;
  frmAlerts := TfrmAlerts.Create(Self);
  try
    frmAlerts.UserID := gasBinder.UserID;
    frmAlerts.ShowModal;
  finally
    frmAlerts.Release;
  end;
end;

procedure TfrmHelpDeskRequest.btnDeviceReqClick(Sender: TObject);
var
  frmHelpDeskDeviceReq: TfrmHelpDeskDeviceReq;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmHelpDeskDeviceReq := TfrmHelpDeskDeviceReq.Create(Self);
  try
    frmHelpDeskDeviceReq.Caller := 'Device Request';
    frmHelpDeskDeviceReq.DeviceRequestID := 0;
    frmHelpDeskDeviceReq.ShowModal;
  finally
    frmHelpDeskDeviceReq.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmHelpDeskRequest.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmHelpDeskRequest.SetHelpdeskID(const Value: integer);
begin
  FHelpdeskID := Value;
end;

procedure TfrmHelpDeskRequest.CopyToFolder(stTopFolder: String; Files: TListBox);
var
  items: String;
begin
  Application.ProcessMessages;

  for Items in Files.Items do
  begin
    TFile.Copy(Items,stTopFolder+'\'+ExtractFilename(Items));
  end;
end;

procedure TfrmHelpDeskRequest.datHelpdeskAfterPost(DataSet: TDataSet);
begin
  inherited;
  FHelpdeskID := DataSet.FieldByName('ID').AsInteger;

  if lbFileList.Count > 0 then
  begin
    sTopFolder := '\\PCT-FS1\HelpDesk-Attachments';
    sTopFolder := sTopFolder + '\' + IntToStr(FHelpdeskID);
    if not DirectoryExists(sTopFolder) then CreateDir(sTopFolder);
    CopyToFolder(sTopFolder, lbFileList);

    updLinkToFiles.ParamByName('HelpdeskID').Value := FHelpdeskID;
    updLinkToFiles.ParamByName('Link').Value := sTopFolder;
    updLinkToFiles.Execute;
  end;

  //SendEmail;
  MessageDlg('Your Help Desk Ticket #  is '''+ IntToStr(FHelpdeskID) + '''.' +#13+#10
                + 'IT Help Desk will get back to you soon.' +#13+#10
                + 'If this is urgent, please call ext. 265.', mtInformation, [mbOK],0);
end;

procedure TfrmHelpDeskRequest.datHelpdeskBeforePost(DataSet: TDataSet);
begin
  inherited;
  if Length(DataSet.FieldByName('Description').AsString) = 0 then
  begin
    MessageDlg('Please include a Description of the Issue.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Rating').AsString) = 0 then
  begin
    MessageDlg('Please include a Severity of the Issue.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmHelpDeskRequest.datHelpdeskNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('RequestedBy').AsString := FRequestedBy;
  DataSet.FieldByName('RequestedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := GasBinder.UserID;
end;

procedure TfrmHelpDeskRequest.btnRFAaddClick(Sender: TObject);
var
  i : Integer;
begin
  inherited;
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

procedure TfrmHelpDeskRequest.btnRFAremoveClick(Sender: TObject);
begin
  inherited;
  if TComponent(Sender).Name = 'btnRFAremove' then
    lbFileList.DeleteSelected
end;

procedure TfrmHelpDeskRequest.btnMoveClick(Sender: TObject);
var
  frmHelpDeskMove: TfrmHelpDeskMove;
begin
  inherited;
  frmHelpDeskMove := TfrmHelpDeskMove.Create(Self);
  try
    frmHelpDeskMove.MoveID := 0;
    frmHelpDeskMove.UserID := gasBinder.UserID;
    frmHelpDeskMove.ShowModal;
  finally
    frmHelpDeskMove.Release;
  end;
end;

procedure TfrmHelpDeskRequest.btnNewHireClick(Sender: TObject);
var
  frmHelpDeskNew: TfrmHelpDeskNew;
begin
  inherited;
  frmHelpDeskNew := TfrmHelpDeskNew.Create(Self);
  try
    frmHelpDeskNew.MoveID := 0;
    frmHelpDeskNew.UserID := gasBinder.UserID;
    frmHelpDeskNew.ShowModal;
  finally
    frmHelpDeskNew.Release;
  end;
end;

procedure TfrmHelpDeskRequest.SendEmail;
var
  sSubject, sRecipients : String;
  slBody, slAttachments: TStringList;
  frmShowEmailInfo: TfrmShowEmailInfo;
begin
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
    if lbFileList.Count > 0 then
      Add('Link to Files: ' + sTopFolder+'<br>');
    Add('====================================================================');
  end;  // with Body

  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmHelpDeskRequest.FormCreate(Sender: TObject);
var
  sSource, sDest: string;
begin
  FormRev := '1.2n';
  inherited;
  sTopFolder := '\\PCT-FS1\HelpDesk-Attachments';
  cbRequestedBy.Enabled := False;

  RegisterFileType(
    'pcthapr',
    'Helpdesk Approval',
    'C:\pctToday\modules\gmHelpdeskApproval.exe',
    'C:\pctToday\modules\gmHelpdeskApproval.exe',
    true);

  sSource := '\\PCT-FS1\pcti$\Applications\pctToday\Modules\gmHelpDeskApproval.exe';
  sDest := 'C:\pctToday\Modules\gmHelpDeskApproval.exe';

  TFile.Copy(sSource,sDest,True);
end;

procedure TfrmHelpDeskRequest.FormShow(Sender: TObject);
begin
  inherited;
  ToolBar1.SetFocus;

  qryFullName.Close;
  qryFullName.ParamByName('UserID').AsString := gasBinder.UserID;
  qryFullName.Open;
  if qryFullName.RecordCount = 1 then
  begin
    FRequestedBy := qryFullName.FieldByName('FullName').AsString;
    cbRequestedBy.Enabled := qryFullName.FieldByName('AllowHelpdesk').AsBoolean;
  end;
  qryFullName.Close;

  qryHistory.Close;
  qryHistory.ParamByName('RequestedBy').AsString := FRequestedBy;
  qryHistory.Open;

  qryRequestBy.Close;
  qryRequestBy.Open;

  qryRating.Close;
  qryRating.Open;

  qryIssueTypes.Close;
  qryIssueTypes.Open;

  datHelpdesk.Close;
  datHelpdesk.Open;
  datHelpdesk.Insert;

  pnlHistory.Caption := 'Help Desk Ticket History for ''' + FRequestedBy + ''' ';
end;

procedure TfrmHelpDeskRequest.tvHistoryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if AItem = tvHistoryLinkToFiles then AAllow := True else AAllow := False;
end;

procedure TfrmHelpDeskRequest.tvHistoryLinkToFilesGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

procedure TfrmHelpDeskRequest.memDescriptionPropertiesChange(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmHelpDeskRequest.RegisterFileType(FileExt, FileTypeDescription,
  ICONResourceFileFullPath, ApplicationFullPath: String;
  OnlyForCurrentUser: boolean);
var
  R: TRegistry;
begin
  R := TRegistry.Create;
  try
    if OnlyForCurrentUser then
      R.RootKey := HKEY_CURRENT_USER
    else
      R.RootKey := HKEY_LOCAL_MACHINE;

    // The following code doesn’t raise exceptions if the
    // registry key cannot be created or opened for sake of
    // simplicity. Your production code should check all the IFs

    if R.OpenKey('\Software\Classes\.' + FileExt, true) then
    begin
      R.WriteString('', FileExt + 'File');
      if R.OpenKey('\Software\Classes\' + FileExt + 'File', true) then
      begin
        R.WriteString('', FileTypeDescription);
        if R.OpenKey('\Software\Classes\' + FileExt + 'File\DefaultIcon', true) then
        begin
          R.WriteString('', ICONResourceFileFullPath);
          if R.OpenKey('\Software\Classes\' + FileExt + 'File\shell\open\command', true) then
            R.WriteString('', ApplicationFullPath + ' "%1"');
        end;
      end;
    end;
  finally
    R.Free;
  end;
  SHChangeNotify(SHCNE_ASSOCCHANGED, SHCNF_IDLIST, NIL, NIL);
end;

{ TListBox }

procedure TListBox.CreateWnd;
begin
  inherited;
  DragAcceptFiles(Handle, true);
end;

procedure TListBox.DestroyWnd;
begin
  inherited;
  DragAcceptFiles(Handle, false);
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
