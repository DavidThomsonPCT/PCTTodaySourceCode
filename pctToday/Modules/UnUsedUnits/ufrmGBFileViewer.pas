(******************************************************************************
 Basic Text File Viewer
 Created:12/15/05:Dennis Dean

  *** NOTE: CALL AS NEEDED... DO NOT LET PROJECT AUTOCREATE THIS UNIT !!!

  EXAMPLE USE:
    if frmFileViewer <> nil then begin
      FreeAndNil(frmFileViewer);
      Application.ProcessMessages;
    end;
    with frmFileViewer do begin
      frmFileViewer := TfrmFileViewer.Create(Self);
      strViewFilename := ugasBinder.AppLog.FileName;
      ShowModal;
    end;
    FreeAndNil(frmFileViewer);

******************************************************************************)
unit ufrmGBFileViewer;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, JvExControls, JvComponent, JvGradient,
  StdCtrls, Menus, JvDialogs, JvMenus, JvComponentBase, JvSystemPopup;

type
  TfrmGBFileViewer = class(TPCTSecureForm)
    Memo1: TMemo;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    Open1: TMenuItem;
    Exit1: TMenuItem;
    N1: TMenuItem;
    JvOpenDialog1: TJvOpenDialog;
    procedure FormCreate(Sender: TObject);
    procedure Set_ViewFilename(strViewFilename: String);
    procedure FormShow(Sender: TObject);
    procedure Exit1Click(Sender: TObject);
    procedure Open1Click(Sender: TObject);
  private
    { Private declarations }
    fstrViewFilename: String;
  public
    { Public declarations }
  property strViewFilename: String read fstrViewFilename write Set_ViewFilename;
  end;

var
  frmGBFileViewer: TfrmGBFileViewer;

implementation

{$R *.dfm}


// create form
procedure TfrmGBFileViewer.FormCreate(Sender: TObject);
begin
  FormRev := '1.1a';
  inherited;
end;


// set the filename to view
procedure TfrmGBFileViewer.Set_ViewFilename(strViewFilename: String);
begin
  fstrViewFileName := strViewFileName;

  if not FileExists(strViewFilename) then begin
MessageBox(0, 'Error opening results file.'+#13+#10+'     Import complete.', '', MB_ICONERROR or MB_OK or MB_SETFOREGROUND or MB_TOPMOST or MB_APPLMODAL);
  end;
    
  memo1.Lines.Clear;
  memo1.Lines.LoadFromFile(fstrViewFilename);
  pctSecureStatusBar.Panels[1].Text := 'Ready...';
end;


// show form
procedure TfrmGBFileViewer.FormShow(Sender: TObject);
var sMsg: String;
begin
  inherited;
  // get the filename for this
  try
  if not FileExists(self.fstrViewFilename) then begin
    sMsg := 'The file (' + fstrViewFilename +') does not exist.';
    MessageBox(0, pChar(sMsg), 'pctFileViewer', MB_ICONWARNING or MB_OK);
    AppLog.Msg := sMsg;
    Self.Close;
  end
  else begin
    memo1.Lines.Clear;
    memo1.Lines.LoadFromFile(fstrViewFilename);
    frmFileViewer.Caption := 'pctFileViewer - Viewing [' + ExtractFileName(strViewfilename) + ']';
  end;
  except
    on e:Exception do
      Application.HandleException(Sender);
  end;
end;


// exit form
procedure TfrmGBFileViewer.Exit1Click(Sender: TObject);
begin
  inherited;
  Close;
end;


// open another logfile
procedure TfrmGBFileViewer.Open1Click(Sender: TObject);
begin
  inherited;

  with jvOpenDialog1 do begin
    jvOpenDialog1.Title := 'Select a log file to view...';
    jvOpenDialog1.InitialDir := '\My Documents\My Applications\';
  end;
  if jvOpenDialog1.Execute then begin
    pctSecureStatusBar.Panels[1].Text := 'Loading file';
    strViewFilename := jvOpenDialog1.FileName;
    frmFileViewer.Caption := 'pctFileViewer - Viewing [' + ExtractFileName(fstrViewfilename) + ']';
  end;
end;

end.
