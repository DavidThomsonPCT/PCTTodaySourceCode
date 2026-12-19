unit uFindProcess;

interface

uses
  windows, sysutils, classes, messages, tlhelp32, StrUtils;

  function FindProcess(APNAME:widestring; var APID: WORD): Boolean;
  function KillProcess(APID: Word): Boolean;
  procedure ListProcesses(slProcesses: TStrings);
  function IsWin2000: Boolean;

implementation

(*** FIND A PROCESS ***)

function FindProcess(APNAME: WideString; var APID: WORD): Boolean;
var
  lAPName : widestring;
  processsnap :THandle;
  pe32 :TPROCESSENTRY32;
begin
  //APID:= -1;
  Result:= False;
  processsnap:=CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS,0);
  if processsnap<>0 then begin
    pe32.dwSize:=sizeof(TPROCESSENTRY32);
    if Process32First(processsnap,pe32) then begin
      APID := 0;
      while Process32Next(processsnap, pe32) do begin
        lAPName := pe32.szExeFile;
        if IsWin2000 then begin
          if (UpperCase(lAPName) = UpperCase(APNAME)) or
             (UpperCase(LeftStr(APNAME, Length(APNAME) - 4)) = UpperCase(lAPName)) or
             (LeftStr(UpperCase(lAPName), 15) = LeftStr(Uppercase(APNAME), 15)) then begin
            //beep;
            APID := pe32.th32ProcessID;
            Result:= True;
            exit;
          end;
        end else begin
          if (UpperCase(lAPName) = UpperCase(APNAME)) or
             (UpperCase(LeftStr(APNAME, Length(APNAME) - 4)) = UpperCase(lAPName)) then begin
            //beep;
            APID := pe32.th32ProcessID;
            Result:= True;
            exit;
          end;
        end;  //if IsWin2000
      end; //while
    end;
  end;
end;

function KillProcess(APID: Word): Boolean;
var
  ph :thandle;
begin
  Result:=False;
  ph:=openprocess(PROCESS_TERMINATE,False,APID);
  if (ph<>0) then begin
    if TerminateProcess(ph,0) then
      Result:=True;
  end;
end;

procedure ListProcesses(slProcesses: TStrings);
var
  //lAPName : widestring;
  processsnap :THandle;
  pe32 :TPROCESSENTRY32;
begin
  //APID:= -1;
  slProcesses.Clear;
  processsnap:=CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS,0);
  if processsnap<>0 then begin
    pe32.dwSize:=sizeof(TPROCESSENTRY32);
    if Process32First(processsnap,pe32) then begin
      while Process32Next(processsnap, pe32) do begin
        slProcesses.Add(pe32.szExeFile);
      end;
    end;
  end;
end;

function IsWin2000: Boolean;
var
  OS: TOSVersionInfo;
begin
  ZeroMemory(@OS, SizeOf(OS));
  OS.dwOSVersionInfoSize := SizeOf(OS);
  GetVersionEx(OS);
  Result := (OS.dwMajorVersion >= 5) and (OS.dwPlatformId = VER_PLATFORM_WIN32_NT);
end;

end.
