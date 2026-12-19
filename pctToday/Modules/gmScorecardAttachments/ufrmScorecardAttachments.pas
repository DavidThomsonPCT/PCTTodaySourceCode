unit ufrmScorecardAttachments;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, IniFiles,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, cxCurrencyEdit, Vcl.AppEvnts, Data.DB, Data.Win.ADODB,
  System.StrUtils, Vcl.Grids, Vcl.DBGrids;

type
  TfrmScorecardAttachments = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    mLog: TMemo;
    Label1: TLabel;
    edtSenderName: TEdit;
    Button1: TButton;
    Label2: TLabel;
    edtScorecardFolder: TEdit;
    cbTimer: TCheckBox;
    Label3: TLabel;
    edtMinutes: TcxCurrencyEdit;
    tmGetFiles: TTimer;
    ApplicationEvents: TApplicationEvents;
    TrayIcon: TTrayIcon;
    conMPCS: TADOConnection;
    spSendSQLEmail: TADOStoredProc;
    Label4: TLabel;
    edtMailBox: TEdit;
    qryNotificationList: TADODataSet;
    dsNotificationList: TDataSource;
    Splitter1: TSplitter;
    pnlEmailList: TPanel;
    Label5: TLabel;
    mDistList: TMemo;
    Label6: TLabel;
    mTestList: TMemo;
    cbTest: TCheckBox;
    procedure FormShow(Sender: TObject);
    procedure cbTimerClick(Sender: TObject);
    procedure tmGetFilesTimer(Sender: TObject);
    procedure ApplicationEventsMinimize(Sender: TObject);
    procedure TrayIconClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
    AttachmentPath, Path, InputFile, OutlookMailBox, SenderName : string;
    FolderSufFix: String;
    function ExtractNumberInString(const aText: String ): String;
    procedure GetEmailAttachments();
    procedure SendSQLEmail(const aImagesPath, aJobNumber: String);
    procedure ShowSuccessBalloon(const Mess: string);
  public
    { Public declarations }
  end;

var
  frmScorecardAttachments: TfrmScorecardAttachments;

implementation

uses ComObj;

{$R *.dfm}

{ TForm1 }

procedure TfrmScorecardAttachments.ApplicationEventsMinimize(Sender: TObject);
begin
  ShowWindow(Application.Handle, SW_HIDE);
  TrayIcon.Visible := True;
  TrayIcon.BalloonTitle := 'Get Scorecard Attachments';
  TrayIcon.BalloonHint  := 'Get Scorecard Attachments';
  TrayIcon.BalloonFlags := bfInfo;
  TrayIcon.ShowBalloonHint;
  TrayIcon.IconIndex := 0;
end;

procedure TfrmScorecardAttachments.Button1Click(Sender: TObject);
begin
  GetEmailAttachments;
end;

procedure TfrmScorecardAttachments.cbTimerClick(Sender: TObject);
var
  interval : integer;
begin
  tmGetFiles.Enabled := cbTimer.Checked;
  edtMinutes.Enabled := cbTimer.Checked;
  interval := Round(edtMinutes.Value * 60000);
  tmGetFiles.Interval := Interval;
  mLog.Lines.Add('Interval set at: '+ IntToStr(Round(tmGetFiles.Interval / 60000)) +' minutes');
end;

function TfrmScorecardAttachments.ExtractNumberInString(
  const aText: String): String;
var
  i: Integer ;
begin
  Result := '' ;
  for i := 1 to length(aText) do
  begin
    if aText[i] in ['0'..'9'] then Result := Result + aText[i];
  end ;
end;

procedure TfrmScorecardAttachments.FormShow(Sender: TObject);
var
  iniFile : TIniFile;
  iniFileName, Minutes : String;
begin
  mLog.Clear;
  iniFileName := ExtractFilePath(Application.ExeName) + ExtractFileName(Application.ExeName);
  iniFileName := ChangeFileExt(iniFileName, '.ini');

  if FileExists(iniFileName) then
  begin
    iniFile := TiniFile.Create(iniFileName);
    AttachmentPath := iniFile.ReadString('Scorecards','AttachDir','Error');
    InputFile      := iniFile.ReadString('Scorecards','InFileMask','Error');
    SenderName     := iniFile.ReadString('Scorecards','SenderName','Error');
    OutlookMailBox := iniFile.ReadString('Scorecards','OutlookMailBox','Error');
    Minutes        := iniFile.ReadString('Scorecards','Minutes','5');
    FolderSufFix   := iniFile.ReadString('Scorecards','FolderSufFix','Scorecards');
    iniFile.Free;
    edtMailBox.Text := OutlookMailBox;
    edtSenderName.Text := SenderName;
    edtScorecardFolder.Text := AttachmentPath;

    if (AttachmentPath = 'Error') or (InputFile = 'Error') or (OutlookMailBox = 'Error') then
    begin
      mLog.Lines.Add('ERROR Reading ini Section: ');
      mLog.Lines.Add('         AttachmentPath: '+AttachmentPath);
      mLog.Lines.Add('         InputFile     : '+InputFile);
      mLog.Lines.Add('         OutlookMailBox: '+OutlookMailBox);
    end
    else
    begin
      mLog.Lines.Add('Reading ini Section:');
      mLog.Lines.Add('         AttachmentPath: '+AttachmentPath);
      mLog.Lines.Add('         InputFile     : '+InputFile);
      mLog.Lines.Add('         OutlookMailBox: '+OutlookMailBox);
      GetEmailAttachments;
      edtMinutes.Text := Minutes;
      cbTimerClick(Self);
    end;
  end
  else
  begin
    mLog.Lines.Add('ini file '+iniFileName+' not found')
  end;

  if cbTimer.Checked then
    mLog.Lines.Add('Interval set at: '+ IntToStr(Round(tmGetFiles.Interval / 60000)) +' minutes');

  mDistList.Lines.Clear;
  qryNotificationList.Close;
  qryNotificationList.Open;
  qryNotificationList.First;
  while not qryNotificationList.eof do
  begin
    mDistList.Lines.Append(qryNotificationList.FieldByName('eMail').AsString);
    qryNotificationList.Next;
  end;
  qryNotificationList.Close;

  if ParamStr(1) = 'autoClose=yes' then Close;
end;

procedure TfrmScorecardAttachments.GetEmailAttachments();
var
  OutlookApp, Mapi, Inbox, MailBox : Variant;
  I, J, K: Integer;
  AttachmentFilename, JobNumber, FileSuffix, RenamedFilename: String;
  ParentJobNum: String;
  FullFoldername : String;
begin
  mLog.Lines.Add('-----------------------------------------');
  mLog.Lines.Add('Opening OutLook...'+FormatDateTime('mm/dd/yyyy hh:mm',Now));
  try
    OutlookApp := GetActiveOleObject('Outlook.Application');
  except
    OutlookApp := CreateOleObject('Outlook.Application');
  end;

  Mapi := OutlookApp.GetNameSpace('MAPI');
  MailBox := Mapi.Folders(OutlookMailBox);
  mLog.Lines.Add('Getting '+OutlookMailBox+' InBox');
  Inbox := MailBox.Folders('Inbox');
  mLog.Lines.Add('Looking for Attachments');

  if Inbox.Items.Count > 0 then
  begin
    for I := Inbox.Items.Count downto 1 do
    begin
      mLog.Lines.Append('Sender Name: '+Inbox.Items(I).SenderName);
      mLog.Lines.Append('Sender EmailAddress: '+Inbox.Items(I).SenderEmailAddress);
      mLog.Lines.Append('Subject: '+Inbox.Items(I).Subject);
      mLog.Lines.Append('To: '+Inbox.Items(I).To);
      JobNumber := ExtractNumberInString(Inbox.Items(I).Subject);

      if Length(JobNumber) = 4 then
      begin
        ParentJobNum := Copy(JobNumber,1, 2)+'00\';
      end;

      if Length(JobNumber) = 5 then
      begin
        ParentJobNum := Copy(JobNumber,1, 2)+'000\';
      end;

      mLog.Lines.Append('Job#: '+JobNumber);

      if ContainsText(Inbox.Items(I).To, edtSenderName.Text) then
      begin
        FullFolderName := AttachmentPath+ParentJobNum+JobNumber+' - '+FolderSufFix;
        ForceDirectories(FullFolderName);
        if Inbox.Items(I).Attachments.Count > 0 then
        begin
          for J := 1 to Inbox.Items(I).Attachments.Count do
          begin
            AttachmentFilename := Inbox.Items(I).Attachments(J).DisplayName;
            if LeftStr(AttachmentFilename,5) = 'image' then continue; // skip 'image*.jpg'

            mLog.Lines.Add(' - ' + AttachmentFilename);

            if not FileExists(FullFolderName+'\'+AttachmentFilename) then
            begin
              Inbox.Items(I).Attachments(J).SaveAsFile(FullFolderName+'\'+AttachmentFilename);
            end
            else
            begin
              K := 0;
              repeat
                Inc(k);
                FileSuffix := ExtractFileExt(AttachmentFileName);
                RenamedFilename := ChangeFileExt(ExtractFileName(AttachmentFilename),'');
                RenamedFilename := RenamedFilename +'('+IntToStr(K)+')' + FileSuffix;
              until not(FileExists(FullFolderName+'\' +RenamedFilename));
              Inbox.Items(I).Attachments(J).SaveAsFile(FullFolderName+'\'+RenamedFilename);
              mLog.Lines.Add('file existed, not copied');
            end;
          end;
        end;
        Inbox.Items(I).Delete;
        ShowSuccessBalloon('Scorecard Attachments found');
        SendSQLEmail(FullFolderName, JobNumber);
      end;
    end;
  end
  else
    mLog.Lines.Add('No Attachments Found');

  mLog.Lines.Add('Closing OutLook');
  VarClear(OutlookApp);
end;

procedure TfrmScorecardAttachments.SendSQLEmail(const aImagesPath, aJobNumber: String);
var
  I: integer;
  slBody, slAttachments: TStringList;
  sRecipients, sPath, sFileName, sSubject: String;
  sHyperLink: string;
begin
  sRecipients   := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject      := 'Scorecard for Job#: '+aJobNumber;

  // recipients
  if cbTest.Checked then
  begin
    for I := 0 to mTestList.Lines.Count - 1 do
    begin
      sRecipients := sRecipients + mTestList.Lines[I]+';'
    end;
  end
  else
  begin
    for I := 0 to mDistList.Lines.Count - 1 do
    begin
      sRecipients := sRecipients + mDistList.Lines[I]+';'
    end;
  end;

  with slBody do
  begin
    sHyperLink := 'file:///'+aImagesPath;
    Add('<a href="'+sHyperLink+'">Images are here '+aImagesPath+'</a><br>');
    Add('<br>');
  end;

  mLog.Lines.Add('Sending Email To:' +sRecipients);

  spSendSQLEmail.Parameters.ParamByName('@USER').Value := 'DavidT';
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := sRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmScorecardAttachments.ShowSuccessBalloon(const Mess: string);
begin
  if TrayIcon.Visible then
  begin
    TrayIcon.BalloonFlags := bfInfo;
    TrayIcon.BalloonTitle := Mess;
    TrayIcon.BalloonHint := 'Click Icon to Open';
    TrayIcon.ShowBalloonHint;
  end;
  TrayIcon.Refresh;
end;

procedure TfrmScorecardAttachments.tmGetFilesTimer(Sender: TObject);
begin
  GetEmailAttachments;
end;

procedure TfrmScorecardAttachments.TrayIconClick(Sender: TObject);
begin
  TrayIcon.Visible := False;
  ShowWindow(Application.Handle, SW_SHOWNORMAL);
  WindowState := wsNormal;
  SetWindowPos(Handle, HWND_TOPMOST,0,0,0,0,SWP_NOSIZE or SWP_NOMOVE);
  SetWindowPos(Handle, HWND_NOTOPMOST,0,0,0,0,SWP_NOSIZE or SWP_NOMOVE);
end;

end.
