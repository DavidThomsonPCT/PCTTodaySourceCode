unit ufrmFileViewer;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, JvExControls, JvComponent, JvGradient, uAppLog,
  StdCtrls, Menus, JvDialogs, JvMenus, JvComponentBase, JvSystemPopup, ExtCtrls,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPSTextLnk,
  dxSkinsCore, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMemo, dxPScxEditorLnks, cxRichEdit, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxClasses, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk;

type
  TfrmFileViewer = class(TForm)
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    Open1: TMenuItem;
    Exit1: TMenuItem;
    Print1: TMenuItem;
    JvOpenDialog1: TJvOpenDialog;
    pnlButtons: TPanel;
    btnClose: TButton;
    dxComponentPrinter1: TdxComponentPrinter;
    N2: TMenuItem;
    dxComponentPrinter1Link1: TcxMemoReportLink;
    Panel1: TPanel;
    mContent: TMemo;
    procedure FormCreate(Sender: TObject);
    procedure Set_ViewFilename(strViewFilename: String);
    procedure FormShow(Sender: TObject);
    procedure Exit1Click(Sender: TObject);
    procedure Open1Click(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure Print1Click(Sender: TObject);
  protected
    procedure WMCommand(var Msg: TWMCommand); message WM_COMMAND;
  private
    { Private declarations }
    fstrViewFilename: String;
    procedure SetMargins(Memo: HWND);
  public
    { Public declarations }
    AppLog: TLogFile;    //leave public so that GUM can make changes to applog.
    property strViewFilename: String read fstrViewFilename write Set_ViewFilename;
  end;

var
  frmFileViewer: TfrmFileViewer;

implementation

{$R *.dfm}


// create form
procedure TfrmFileViewer.FormCreate(Sender: TObject);
begin
  if AppLog = nil then AppLog:= TLogFile.Create(self);

  mContent.ScrollBars := ssVertical;
  mContent.Lines.Text := '';
  SetMargins(mContent.Handle);
  Self.BringToFront;
end;

procedure TfrmFileViewer.FormDestroy(Sender: TObject);
begin
  AppLog.Msg:= '  Destroying frmFileViewer.';
end;

// set the filename to view
procedure TfrmFileViewer.SetMargins(Memo: HWND);
var
  Rect: TRect;
begin
  SendMessage(Memo, EM_GETRECT, 0, Longint(@Rect));
  Rect.Right := Rect.Right - GetSystemMetrics(SM_CXHSCROLL);
  SendMessage(Memo, EM_SETRECT, 0, Longint(@Rect));
end;

procedure TfrmFileViewer.Set_ViewFilename(strViewFilename: String);
begin
  Applog.Msg:= '  ENTER Set_ViewFileName(' + strViewFilename + ')';
  fstrViewFileName := strViewFileName;

  if not FileExists(strViewFilename) then
  begin
    MessageBox(0, 'Cannot find file.', '', MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
    AppLog.Msg:= '    Cannot find file.';
  end
  else
  begin
    mContent.Lines.Clear;
    mContent.Lines.LoadFromFile(fstrViewFilename);
    AppLog.Msg:= '    Loaded ' + strViewFilename;
  end;
  AppLog.Msg:= '  EXIT Set_ViewFileName';
end;


procedure TfrmFileViewer.WMCommand(var Msg: TWMCommand);
begin
  if (Msg.Ctl = mContent.Handle) and (Msg.NotifyCode = EN_UPDATE) then
  begin
    if mContent.Lines.Count > 6 then   // maximum 6 lines
      mContent.ScrollBars := ssVertical
    else
    begin
      if mContent.ScrollBars <> ssNone then
      begin
        mContent.ScrollBars := ssNone;
        SetMargins(mContent.Handle);
      end;
    end;
  end;
  inherited;
end;

// show form
procedure TfrmFileViewer.FormShow(Sender: TObject);
var sMsg: String;
begin
  AppLog.Msg:= '  ENTER FormShow';
  // get the filename for this
  try
    if not FileExists(self.fstrViewFilename) then
    begin
      sMsg := 'The file (' + fstrViewFilename +') does not exist.';
      MessageBox(0, pChar(sMsg), 'pctFileViewer', MB_ICONWARNING or MB_OK);
      AppLog.Msg := sMsg + ' Closing frmFileViewer.';
      Self.Close;
    end;
  except
    on e:Exception do Application.HandleException(Sender);
  end;
  AppLog.Msg:= '  EXIT FormShow';
end;


procedure TfrmFileViewer.Print1Click(Sender: TObject);
begin
  dxComponentPrinter1.Preview(True);
//  dxComponentPrinter1.Print(True,nil,nil);
end;

// exit form
procedure TfrmFileViewer.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmFileViewer.Exit1Click(Sender: TObject);
begin
  Close;
end;


// open another logfile
procedure TfrmFileViewer.Open1Click(Sender: TObject);
begin
  with jvOpenDialog1 do
  begin
    jvOpenDialog1.Title := 'Select a log file to view...';
    jvOpenDialog1.InitialDir := '\My Documents\My Applications\';
  end;
  if jvOpenDialog1.Execute then
  begin
    strViewFilename := jvOpenDialog1.FileName;
    frmFileViewer.Caption := 'pctFileViewer - Viewing [' + ExtractFileName(fstrViewfilename) + ']';
  end;
end;

end.
