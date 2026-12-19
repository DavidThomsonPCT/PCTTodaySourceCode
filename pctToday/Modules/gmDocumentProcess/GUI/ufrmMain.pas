unit ufrmMain;

interface

uses
  Winapi.Windows,
  Winapi.Messages,

  System.SysUtils,
  System.Variants,
  System.Classes,

  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.ComCtrls,

  uDocumentProcessEngine,
  uDocumentRepository,
  uConfig;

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
    procedure FormCreate(Sender: TObject);
    procedure btnProcessNowClick(Sender: TObject);
    procedure btnSettingsClick(Sender: TObject);
    procedure btnHistoryClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FEngine : TDocumentProcessEngine;
    FRepository : TDocumentRepository;
    FConfig     : TDocumentProcessConfig;
    procedure UpdateStatus;
  public
  end;

var
  MainForm: TfrmMainForm;

implementation

{$R *.dfm}

uses
  frmSettings,
  frmHistory;

procedure TfrmMainForm.FormCreate(Sender: TObject);
begin
  Caption := 'DocumentProcess';
  UpdateStatus;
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

procedure TfrmMainForm.btnProcessNowClick(Sender: TObject);
begin
  MemoLog.Lines.Add('Processing Started');
  try
    if Assigned(FEngine) then
      FEngine.ProcessInbox;
    MemoLog.Lines.Add('Processing Complete');
  except
    on E : Exception do
      MemoLog.Lines.Add(E.Message);
  end;
  UpdateStatus;
end;

procedure TfrmMainForm.btnSettingsClick(Sender: TObject);
begin
  with TfrmSettings.Create(Self, FConfig) do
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
var
  HistoryForm: TfrmHistory;
begin
  HistoryForm := TfrmHistory.Create(Self);
  try
    HistoryForm.ShowModal;
  finally
    HistoryForm.Release;
  end;
end;

procedure TfrmMainForm.UpdateStatus;
begin
  lblFilesToday.Caption := 'Files Today: 0';
  lblPendingFiles.Caption := 'Pending Files: 0';
  lblLastRun.Caption := 'Last Run: Never';
  lblErrors.Caption := 'Errors: 0';
end;

end.
