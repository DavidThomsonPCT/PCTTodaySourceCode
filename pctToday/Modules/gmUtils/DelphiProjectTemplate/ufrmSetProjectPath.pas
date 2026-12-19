unit ufrmSetProjectPath;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, System.UITypes;

type
  TfrmSetProjectPath = class(TForm)
    Panel1: TPanel;
    pnlBottom: TPanel;
    btnOK: TButton;
    btnCancel: TButton;
    JvDirectoryEdit1: TJvDirectoryEdit;
    procedure btnOKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
  private
    FProjectFolder: String;
    procedure SetProjectFolder(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property ProjectFolder: String read FProjectFolder write SetProjectFolder;
  end;

var
  frmSetProjectPath: TfrmSetProjectPath;

implementation

{$R *.dfm}

{ TfrmSetProjectPath }

procedure TfrmSetProjectPath.btnCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmSetProjectPath.btnOKClick(Sender: TObject);
begin
  FProjectFolder := JvDirectoryEdit1.Directory;
  if not(DirectoryExists(FProjectFolder)) then
  begin
    if (MessageDlg('Folder does not exist.'+#13+#10+'Create it?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      ForceDirectories(FProjectFolder);
  end;

  Close;
end;

procedure TfrmSetProjectPath.FormShow(Sender: TObject);
begin
  JvDirectoryEdit1.Directory := FProjectFolder;
end;

procedure TfrmSetProjectPath.SetProjectFolder(const Value: String);
begin
  FProjectFolder := Value;
end;

end.
