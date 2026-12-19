unit ufrmFileInfo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Registry;

type
  TfrmFileInfo = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    edtFileName: TEdit;
    Label2: TLabel;
    edtFileAssociation: TEdit;
    Label3: TLabel;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    FFileName: String;
    procedure SetFileName(const Value: String);
    function GetAssociation(const DocFileName: string): string;
  public
    { Public declarations }
    property FileName: String read FFileName write SetFileName;
  end;

var
  frmFileInfo: TfrmFileInfo;

implementation

{$R *.dfm}

{ TfrmFileInfo }

procedure TfrmFileInfo.FormShow(Sender: TObject);
begin
  edtFileName.Text := FFileName;
  edtFileAssociation.Text := GetAssociation(FFileName);
  Label3.Visible := not(FileExists(FFileName));
end;

function TfrmFileInfo.GetAssociation(const DocFileName: string): string;
var
  FileClass: string;
  Reg: TRegistry;
begin
  Result := '';
  Reg := TRegistry.Create(KEY_EXECUTE);
  Reg.RootKey := HKEY_CLASSES_ROOT;
  FileClass := '';
  if Reg.OpenKeyReadOnly(ExtractFileExt(DocFileName)) then
  begin
    FileClass := Reg.ReadString('');
    Reg.CloseKey;
  end;
  if FileClass <> '' then begin
    if Reg.OpenKeyReadOnly(FileClass + '\Shell\Open\Command') then
    begin
      Result := Reg.ReadString('');
      Reg.CloseKey;
    end;
  end;
  Reg.Free;
end;

procedure TfrmFileInfo.SetFileName(const Value: String);
begin
  FFileName := Value;
end;

end.
