unit ufrmProgress;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, JvProgressBar, JvXPProgressBar, ExtCtrls,
  JvExExtCtrls, JvImageRotate, JvGIF, JvExControls, JvComponent, JvXPCore,
  JvXPButtons, JvExStdCtrls, JvBehaviorLabel, JvStarfield, dxGDIPlusClasses;

type
  TfrmProgress = class(TForm)
    sdTimer: TTimer;
    Panel1: TPanel;
    lblCaption: TJvBehaviorLabel;
    lblStatement: TJvBehaviorLabel;
    btnCancel: TJvXPButton;
    ProgressBar: TJvXPProgressBar;
    Image1: TImage;
    procedure btnCancelClick(Sender: TObject);
    procedure sdTimerTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);

    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure JvImageRotate1Click(Sender: TObject);
  private
    { Private declarations }
    fUseLog: Boolean;
    procedure SetUseLog(bValue: Boolean);

  public
    { Public declarations }
    MaxCount: Integer;
    bUserCancelled: Boolean;
    procedure MakeSplash;

  published
    property UseLog: Boolean read fUseLog write SetUseLog;
  end;

var
  frmProgress: TfrmProgress;

implementation
uses uAppLog;
{$R *.dfm}

// create the form
procedure TfrmProgress.FormCreate(Sender: TObject);
begin
  // form create
  bUserCancelled := False;
end;



// display progress to user
procedure TfrmProgress.FormShow(Sender: TObject);
begin
  // Make sure this form stays on top of EVERYTHING !!!
  with Self do
    SetWindowPos(Self.Handle, HWND_TOPMOST, Self.Left, Self.Top, Self.Width, Self.Height, SWP_NOACTIVATE or {SWP_NOMOVE or} SWP_NOSIZE);
end;



procedure TfrmProgress.JvImageRotate1Click(Sender: TObject);
begin

end;

// set the uselog flag
procedure TfrmProgress.SetUseLog(bValue: Boolean);
begin
  if fUseLog <> bValue then
    fUseLog := bValue;

  // use logfile ?
  if fUseLog then
    if AppLog = nil then
      AppLog := TLogFile.Create(Self);  // destroyed by form
end;



// make the form a splash screens
procedure TfrmProgress.MakeSplash;
begin
//  BorderStyle := bsNone;
  btnCancel.Visible := False;
  ProgressBar.visible := False;
  lblStatement.Top := 40;
  lblStatement.BehaviorOptions.Active := True;
  Show;
  Update;
end;



// cancel the operation
procedure TfrmProgress.btnCancelClick(Sender: TObject);
begin
  bUserCancelled := True;     // ACCESS THIS VAR TO SEE IF USER CANCELLED
  Hide; // Close;
end;



// Respond to Timer firing.  Timer is used on application shutdown or other
// remote control commands.  If the user does not respond to the status
// message, then the application continues execution after a specified
// amount of time has passed (Currently 5 seconds)
procedure TfrmProgress.sdTimerTimer(Sender: TObject);
begin
  if Self.Visible then
    Self.Close;
  AppLog.Msg := 'User inactive timeout: Continuing execution...';
  sdTimer.Enabled := False;
end;


// close the form
procedure TfrmProgress.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
