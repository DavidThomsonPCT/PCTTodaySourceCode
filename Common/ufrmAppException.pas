unit ufrmAppException;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxCheckBox, StdCtrls,
  JvExControls, JvComponent, JvGradient, ComCtrls, JvExComCtrls, JvComCtrls,
  cxButtons, cxTextEdit, cxMemo, ExtCtrls, cxLabel,jpeg, idBaseComponent,
  idComponent, idTCPConnection, idTCPClient,idMessage,idMessageClient,
  iDSMTP, Registry, INIFiles, DB, Menus, cxLookAndFeelPainters,
  IdExplicitTLSClientServerBase, IdSMTPBase, idAttachment, idAttachmentFile,
  dxSkinsCore, ADODB, cxGraphics, cxLookAndFeels, dxUIAClasses;

type
  TfrmAppExceptionHandler = class(TForm)
    PageControl: TJvPageControl;
    pgExceptionNotification: TTabSheet;
    jvGradient: TJvGradient;
    pgSettings: TTabSheet;
    JvGradient1: TJvGradient;
    lblServerName: TLabel;
    lblServerPort: TLabel;
    lblEmailAddress: TLabel;
    lblCompanyName: TLabel;
    lblContactName: TLabel;
    lblContactEmailAddress: TLabel;
    cbIncludeAttachments: TcxCheckBox;
    edServerName: TcxTextEdit;
    edServerPort: TcxTextEdit;
    edEmailAddress: TcxTextEdit;
    edCompanyName: TcxTextEdit;
    edContactName: TcxTextEdit;
    edContactEmail: TcxTextEdit;
    btnUpdateSettings: TcxButton;
    lblSettingsTitle: TLabel;
    memError: TcxMemo;
    btnSendReport: TcxButton;
    btnOk: TcxButton;
    bvlSettings: TBevel;
    lblVerifySettings: TcxLabel;
    lblExceptionTitle: TLabel;
    bvlException: TBevel;
    spSendExceptionEmail: TADOStoredProc;
    procedure btnUpdateSettingsClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    sClassName: String;
    sErrMsg:    String;
    procedure ShowNotification(Sender: TObject; E: Exception);
    procedure CaptureScreen;
  public
    { Public declarations }
    procedure AppException(Sender: TObject; E: Exception);
    procedure SendEmail;
    procedure ShowInfo(strInfo: String);
    procedure ShowError(strException: String);
  end;

var frmAppExceptionHandler: TfrmAppExceptionHandler;
    siniFileName, sSection: String;
    AppIniFile: TIniFile;
    sImageFileName: String;
const
  RegistryKeyName = '\SOFTWARE\pctToday\ExceptionHandling';
  CRLF = #13#10;

implementation

uses
  ugasBinder, udmGASBinder, pctUserClass, uAppLog;

{$R *.dfm}

procedure TfrmAppExceptionHandler.AppException(Sender: TObject; E: Exception);
begin
  if E.ClassName = 'EcxEditValidationError' then Exit;
  ShowNotification(Sender, E);
end;

procedure TfrmAppExceptionHandler.ShowNotification(Sender: TObject; E: Exception);
begin
  AppLog.Msg := 'ENTER frmAppExceptionHandler.ShowNotification';
  
  if frmAppExceptionHandler = nil then
    frmAppExceptionHandler := TfrmAppExceptionHandler.Create(Self);

  with frmAppExceptionHandler do begin
    sClassName := E.ClassName;
    sErrMsg := E.Message;

    with memError do begin
      Lines.Clear;   // Clear Lines
      // Assign Values
      Lines.Add('An exception occurred while using ' + Application.ExeName + '.');
      Lines.Add('');
      Lines.Add('Exception Type: ' + E.ClassName);
      Lines.Add('Application Name: ' + Application.ExeName + '.');
      Lines.Add('Additional Error Message: ' + E.Message);
      Lines.Add('');
      Lines.Add('Please restart your program to clear the error log.');
      Lines.Add('Thank you for your patience as we work on resolving this issue.');
    end;    // with

    if self.Visible then Hide;
    try
      SendEmail;
    except on E: Exception do
    end;
    ShowModal;      // Show Form
    Hide;
  end;
  AppLog.Msg := 'EXIT frmAppExceptionHandler.ShowNotification';
end;

procedure TfrmAppExceptionHandler.btnUpdateSettingsClick(Sender: TObject);
begin
  AppLog.Msg := '  ENTER btnUpdateSettingsClick';
  with AppIniFile do begin
    WriteString(sSection, 'KeyExists', 'Exists');
    WriteString(sSection, 'ServerName', Self.edServerName.Text);
    WriteString(sSection, 'ServerPort', Self.edServerPort.Text);
    WriteString(sSection, 'NotificationEmailAddress', Self.edEmailAddress.Text);
    WriteString(sSection, 'CompanyName', Self.edCompanyName.Text);
    WriteString(sSection, 'ContactName', gasBinder.UserID);
    WriteString(sSection, 'ContactEmailAddress', gasBinder.UserID + '@4pct.com');
    WriteString(sSection, 'IncludeAttachments', 'Yes');
    if (Self.cbIncludeAttachments.Checked) then
      WriteString(sSection, 'IncludeAttachments', 'Yes')
    else
      WriteString(sSection, 'IncludeAttachments', 'No');
  end;    // with
  AppLog.Msg := '  EXIT btnUpdateSettingsClick';
end;

procedure TfrmAppExceptionHandler.FormCreate(Sender: TObject);
begin
  AppLog.Msg := 'ENTER frmAppExceptionHandler.FormCreate('+Sender.ClassName + ')';
  // lets create this applications iniFile
  siniFileName := Application.ExeName ;
  siniFileName := ChangeFileExt(siniFileName, '.ini');
  sImageFileName := '\App Exception.jpg';

  AppIniFile := TIniFile.Create(siniFileName);
  sSection := 'Exception Handling';
  with AppIniFile do begin
    // if this is the first run and ini does not exist, then create
    if (ReadString(sSection, 'KeyExists', '') = '') then begin
      AppLog.Msg := 'Application settings file does not exist... creating';
      WriteString(sSection, 'KeyExists', 'Exists');
      WriteString(sSection, 'ServerName', 'pctCluster');
      WriteString(sSection, 'ServerPort', '25');
      WriteString(sSection, 'NotificationEmailAddress', 'BiancaRuehlig@4pct.com');
      WriteString(sSection, 'CompanyName', 'Precision Cabinet and Trim');
      WriteString(sSection, 'IncludeAttachments', 'Yes');  // default YES
    end;

    // Now read values into form objects
    Self.edServerName.Text   := ReadString(sSection, 'ServerName', '');
    Self.edServerPort.Text   := ReadString(sSection, 'ServerPort', '');
    Self.edEmailAddress.Text := ReadString(sSection, 'NotificationEmailAddress', '');
    Self.edCompanyName.Text  := ReadString(sSection, 'CompanyName', '');
    Self.edContactName.Text  := gasBinder.UserID;
    Self.edContactEmail.Text := gasBinder.UserID + '@4pct.com';
    if (ReadString(sSection, 'IncludeAttachments', '') = 'Yes') then
      Self.cbIncludeAttachments.Checked := true  // Check Box
    else
      Self.cbIncludeAttachments.Checked := False;

  end;    // with
  AppLog.Msg := 'EXIT frmAppExceptionHandler.FormCreate('+Sender.ClassName + ')';
end;

procedure TfrmAppExceptionHandler.CaptureScreen;
var DC: HDC;
    BitmapImage: TBitmap;
    JpegImage: TJPEGImage;
    sIncludeAttach: String;
begin
  sIncludeAttach := AppIniFile.ReadString(sSection, 'IncludeAttachments', '');
  if (sIncludeAttach <> 'Yes') then
    Exit;

  AppLog.Msg := 'ENTER frmAppExceptionHandler.CaptureScreen';
  DC := GetDC(GetDesktopWindow);    // Assign Device Context
  BitmapImage := TBitmap.Create;
  JpegImage := TJPEGImage.Create;

  try
    BitmapImage.Width  := GetDeviceCaps(DC,HORZRES);
    BitmapImage.Height := GetDeviceCaps(DC,VERTRES);
    BitBlt(BitmapImage.Canvas.Handle,0,0,BitmapImage.Width,BitmapImage.Height,DC,0,0,SRCCOPY);
    JpegImage.Assign(BitmapImage);
    JpegImage.CompressionQuality := 75;
    JpegImage.SaveToFile(ExtractFilePath(Application.ExeName) + sImageFilename);
  finally
    ReleaseDC(GetDesktopWindow,DC);
    JpegImage.Free;
    BitmapImage.Free;
  end;
  AppLog.Msg := 'EXIT frmAppExceptionHandler.CaptureScreen';
end;

procedure TfrmAppExceptionHandler.ShowInfo(strInfo: String);
begin
  MessageBox(0, pChar(strInfo), 'gasBinder Exception Handler', MB_ICONINFORMATION or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
end;

procedure TfrmAppExceptionHandler.SendEmail;
var
  User, Subject, Body, Attachment: string;
  Path, FileName: String;
//  errName: String;
  Log: TStringList;
//  ErrorFile: TextFile;
begin
  User := gasBinder.UserID;
  Subject := ' Exception in: ' + ExtractFileName(Application.Exename) + ' at ' + DateTimeToStr(Now);
  Body    := memError.Lines.Text;

  Path := gasBinder.LogFilesFolder;
  FileName := ExtractFileName(AppLog.FileName);
  FileName := ChangeFileExt(FileName,'.txt');

  Log := TStringList.Create;
  Log.LoadFromFile(AppLog.FileName);
  Log.SaveToFile(Path+FileName);
  Log.Free;

  Attachment := Path+Filename;

  spSendExceptionEmail.Parameters.ParamByName('@USER').Value := User;
  spSendExceptionEmail.Parameters.ParamByName('@SUBJECT').Value := Subject;
  spSendExceptionEmail.Parameters.ParamByName('@HTMLBODY').Value := 'UserID: '+User + ' Body:'+Body;
  spSendExceptionEmail.Parameters.ParamByName('@ATTACHMENT').Value := Attachment;
  spSendExceptionEmail.ExecProc;
end;

procedure TfrmAppExceptionHandler.ShowError(strException: String);
begin
  MessageBox(0, pChar(strException), 'gasBinder Exception Handler', MB_ICONINFORMATION or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
  AppLog.Msg := '  ' + strException;
end;

procedure TfrmAppExceptionHandler.btnOkClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmAppExceptionHandler.FormShow(Sender: TObject);
begin
  Application.OnException := frmAppExceptionHandler.AppException;
end;


end.
