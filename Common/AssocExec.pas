// Execute a file via windows mapped association from the file extension.
//Account for following parameters:
//        : In/Out process
//        : follow shortcut
//
unit AssocExec;

interface

uses
  Windows, Messages, SysUtils, Classes, registry, strUtils;

type
  TAssocExec = class(TComponent)
  private
    FFileName:String;
//    FWait:Boolean;
  protected
    function GetFileName:String;
    procedure SetFileName(a:String);
//    function GetWait:Boolean;
//    procedure SetWait(a:Boolean);
  public
    function Execute:Boolean;
  published
    property FileName:String read GetFileName write SetFileName;

  end;

procedure Register;

implementation

uses
  Dialogs;

function TAssocExec.GetFileName:String;
begin
  result:=FFileName;
end;

procedure TAssocExec.SetFileName(a:String);
begin
  FFileName:=a;
end;

function TAssocExec.Execute:Boolean;
var
  reg: TRegistry;
  temp: String;
  x: Integer;
begin
  result:=false;

  // validate file
  if (not FileExists(FFileName)) then Exit;
  if (Length(FFileName)<5) then Exit;

  // check to see if file exists in registry
  reg := TRegistry.Create();
  reg.RootKey:=HKEY_CLASSES_ROOT;
  temp := Copy(FFileName, Length(FFileName)-3, 4);

  // file not found in registry
  if (not reg.OpenKey(temp, false)) then begin
    MessageDlg('  This file type is does not have '+#13+#10+'a windows registered association.'+#13+#10+''+#13+#10+'      Cannot Execute.', mtError, [mbOK], 0);
    reg.Free;
    Exit;
  end;
  temp:=reg.ReadString('');
  reg.CloseKey();

  // file found... get the app
  if (not reg.OpenKey(temp+'\shell\open\command', false)) then begin
    reg.Free;
    Exit;
  end;
  temp := reg.ReadString('');
  reg.CloseKey();

  reg.Free;

  // check for \%SsystemRoot%\System32\
  if AnsiContainsText(temp,'%SystemRoot%\system32\') then
//    StringReplace(temp,'%SystemRoot%\system32\','',[rfReplaceAll,rfIgnoreCase]);
    Delete(temp,1, 22);
  // check for %1 after filename...  
  x := Pos('%', temp);
  if x = 0 then
    Exit;


  Delete(temp, x, 2);  // delete the %1 at end of path
  Insert(FFileName, temp, x);  // add file at end of path

  x := WinExec(PChar(temp), SW_SHOWNORMAL);
  if x > 31 then
    result:=true;
end;

procedure Register;
begin
  RegisterComponents('AssocExec', [TAssocExec]);
end;

end.
