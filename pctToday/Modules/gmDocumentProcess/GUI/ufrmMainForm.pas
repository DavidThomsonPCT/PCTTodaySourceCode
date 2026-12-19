unit ufrmMainForm;

interface

uses
  Winapi.Windows,
  Winapi.Messages,

  System.SysUtils,
  System.Variants,
  System.Classes,
  System.IOUtils,
  System.Types,

  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.ComCtrls,

  uDocumentProcessEngine,
  uDocumentRepository,
  uConfig,
  uLogging,
  uDocumentMover;

type
  TfrmMainForm = class(TForm)
    pnlTop: TPanel;
    btnProcessNow: TButton;
    btnSettings: TButton;
    btnHistory: TButton;
    btnRefresh: TButton;
    StatusBar1: TStatusBar;
    grpStatus: TGroupBox;
    lblFilesToday: TLabel;
    lblPendingFiles: TLabel;
    lblLastRun: TLabel;
    lblErrors: TLabel;
    MemoLog: TMemo;
    tmrRefresh: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure btnProcessNowClick(Sender: TObject);
    procedure btnSettingsClick(Sender: TObject);
    procedure btnHistoryClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure tmrRefreshTimer(Sender: TObject);
  private
    FEngine : TDocumentProcessEngine;
    FRepository : TDocumentRepository;
    FConfig : TDocumentProcessConfig;
    FLogger : IDocumentLogger;
    FMover : TDocumentMover;
    FLastRun: TDateTime;
    procedure UpdateStatus;
  public
  end;

var
  frmMainForm: TfrmMainForm;

implementation

{$R *.dfm}

uses
  ufrmSettingsForm, ufrmHistoryForm, udmDocumentProcess;

procedure TfrmMainForm.FormCreate(Sender: TObject);
begin
  dmDocumentProcess.Connect;

  FLogger :=
    TFileLogger.Create(
      'C:\ProgramData\DocumentProcess\DocumentProcess.log');

  FRepository :=
    TDocumentRepository.Create(
      dmDocumentProcess.ConMPCS,
      FLogger);

  FConfig := FRepository.LoadConfiguration;

  FMover := TDocumentMover.Create(FConfig);

  FEngine :=
    TDocumentProcessEngine.Create(
      FRepository,
      FMover,
      FLogger,
      FConfig);

  tmrRefresh.Interval := 10000;
  tmrRefresh.Enabled := True;
end;

procedure TfrmMainForm.FormShow(Sender: TObject);
begin
  Width := 1000;
  Height := 700;

  Left := 100;
  Top := 100;

  WindowState := wsNormal;

  BringToFront;
  SetFocus;

  Caption := 'DocumentProcess Running';
end;

procedure TfrmMainForm.tmrRefreshTimer(Sender: TObject);
begin
  UpdateStatus;
end;

procedure TfrmMainForm.btnProcessNowClick(Sender: TObject);
begin
  MemoLog.Lines.Add('Processing Started');
  try
    if Assigned(FEngine) then
    begin
      FEngine.ProcessInbox;
      FLastRun := Now;
    end;
    MemoLog.Lines.Add('Processing Complete');
  except
    on E : Exception do
      MemoLog.Lines.Add(E.Message);
  end;
  UpdateStatus;
end;

procedure TfrmMainForm.btnRefreshClick(Sender: TObject);
begin
  UpdateStatus;

  MemoLog.Lines.Add(FormatDateTime('hh:nn:ss',Now) +' Refreshed');
end;

procedure TfrmMainForm.btnSettingsClick(Sender: TObject);
begin
  if FConfig = nil then
    raise Exception.Create('FConfig is nil in frmMain');

  with TfrmSettingsForm.Create(Self, FConfig) do
  try
    if ShowModal = mrOk then
    begin
      FRepository.SaveConfiguration(FConfig);
      MemoLog.Lines.Add('Configuration saved.');
    end;
  finally
    Free;
  end;
end;

procedure TfrmMainForm.btnHistoryClick(Sender: TObject);
begin
  try
    frmHistoryForm.ShowModal;
  finally
    frmHistoryForm.Release;
  end;
end;

procedure TfrmMainForm.UpdateStatus;
var
  Files: TStringDynArray;
begin

  if Assigned(FConfig) then
  begin
    Files :=
      TDirectory.GetFiles(FConfig.InboxPath,'*.pdf',
        TSearchOption.soTopDirectoryOnly);

    lblPendingFiles.Caption :=
      Format('Pending Files: %d', [Length(Files)]);

    if Length(Files) > 0 then
    begin
      for var I := 0 to Length(Files) - 1 do
      begin
        MemoLog.Lines.Add(Files[i]);
      end;
    end;
  end;

  lblFilesToday.Caption := FormatDateTime('"Today:" mm/dd/yyyy',Now);

  if FLastRun > 0 then
    lblLastRun.Caption :=
      'Last Run: ' +FormatDateTime('mm/dd/yyyy hh:nn:ss',FLastRun)
  else
    lblLastRun.Caption :='Last Run: Never';

  lblFilesToday.Caption := Format('Files Today: %d',[FRepository.GetFilesProcessedToday]);
end;

end.
