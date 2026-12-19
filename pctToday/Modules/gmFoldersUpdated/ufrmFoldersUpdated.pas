unit ufrmFoldersUpdated;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, IOUtils, Types, Vcl.StdCtrls, System.StrUtils,
  Data.DB, Vcl.Grids, Vcl.DBGrids, dxmdaset, Data.Win.ADODB;

type
  TfrmFoldersUpdated = class(TForm)
    Edit1: TEdit;
    btnGo: TButton;
    dxMemData1: TdxMemData;
    dxMemData1JobNum: TStringField;
    DataSource1: TDataSource;
    conMPCS: TADOConnection;
    cmdInsert: TADOCommand;
    dxMemData1FolderPath: TStringField;
    Label1: TLabel;
    Label2: TLabel;
    lbStarted: TLabel;
    lbFinished: TLabel;
    Label3: TLabel;
    lbCount: TLabel;
    procedure btnGoClick(Sender: TObject);
  private
    { Private declarations }
    function GetJobNum(const aDirname: string): string;
    function GetParentDir(const aDirname: string): string;
  public
    { Public declarations }
  end;

var
  frmFoldersUpdated: TfrmFoldersUpdated;

implementation

{$R *.dfm}

procedure TfrmFoldersUpdated.btnGoClick(Sender: TObject);
var
  LList: TStringDynArray;
  I: Integer;
  LSearchOption: TSearchOption;
  ProjectDir, DropboxDir: string;
  aDirName: String;
begin
  Screen.Cursor := crHourGlass;
  lbFinished.Caption := '00:00:00';
  lbCount.Caption := '0';
  lbStarted.Caption := TimeToStr(Now);

  dxMemData1.Open;
  aDirName := Edit1.Text;
  LSearchOption := TSearchOption.soAllDirectories;
  LList := TDirectory.GetDirectories(aDirname, '1 Cabinets', LSearchOption);
  dxMemData1.DisableControls;
  for I := 0 to Length(LList) - 1 do
  begin
    lbCount.Caption := IntToStr(i+1);
    Application.ProcessMessages;
    dxMemData1.Insert;
    dxMemData1.FieldByName('JobNum').AsString := GetJobNum(LList[i]);
    dxMemData1.FieldByName('FolderPath').AsString :=  LList[i];
    dxMemData1.Post;
  end;

  dxMemData1.First;
  while not dxMemData1.eof do
  begin
    cmdInsert.Parameters.ParamByName('JobNum').Value := dxMemData1.FieldByName('JobNum').AsString;
    cmdInsert.Parameters.ParamByName('FolderPath').Value := dxMemData1.FieldByName('FolderPath').AsString;
    cmdInsert.Execute;
    dxMemData1.Next;
  end;
  lbFinished.Caption := TimeToStr(Now);
  dxMemData1.EnableControls;
  dxMemData1.First;
  Screen.Cursor := crDefault;
end;

function TfrmFoldersUpdated.GetJobNum(const aDirname: string): string;
var
  endPos: integer;
  sPath: String;
begin
  Result := '';
  sPath := GetParentDir(aDirname);
  endPos := Pos(' ',sPath);
  Result := Copy(sPath, 1, endPos);
end;

function TfrmFoldersUpdated.GetParentDir(const aDirname: string): string;
var
  sl : TStringList;
begin
  Result := '';
  sl := TStringList.Create;
  try
    sl.StrictDelimiter := True;
    sl.Delimiter := '\';
    sl.DelimitedText := aDirname;
    Result := (sl[sl.Count-2])+'\';
  finally
    sl.Free;
  end;
end;

end.
