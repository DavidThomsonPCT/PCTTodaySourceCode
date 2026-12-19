unit uMemoUtils;
//****************************************************************************
// TmemoUtils.pas
// Dennis Dean
// 03/14/1998
//****************************************************************************

interface

uses sysutils, stdctrls, dialogs, forms, printers;

implementation

//****************************************************************************
// ReadFromFile:
// This procedure reads the memo contents from a given file Path Name
procedure ReadFromFile(MemoName : TMemo; FileName : string);
var
  OpenFile  : TextFile;   // The text file
  Line    : string;       // The line read in

begin
  MemoName.Lines.Clear;            // Empty the memo
  AssignFile(OpenFile, FileName);  // Associate OpenFile with file name
  Reset(OpenFile);                 // Open it without clobbering it
  try
    try
      while not Eof(OpenFile) do begin
        Readln(OpenFile,Line);
        MemoName.Lines.Add(Line);
      end;
    except on E:EInOutError do
      MessageDlg('Can Not Read error: ' + IntToStr(E.ErrorCode), mtError, [mbOK], 0);
    end;
  finally
    CloseFile(openFile);
  end
end;


//****************************************************************************
// SaveToFile:
//  This procedure saves the contents of a Memo to a given file Path and Name
procedure SaveToFile(MemoName : TMemo; FileName : string);
var
  OpenFile : TextFile;   // The text file
  Counter  : integer;    // Loop counter
begin
  AssignFile(OpenFile, FileName);  // Associate OpenFile with Given File
  Rewrite(OpenFile);               // Open it
  try
    try
      for Counter := 0 to MemoName.Lines.Count - 1 do
        Writeln(OpenFile, Memoname.Lines[Counter]);
      MessageDlg('Memo Save into Text File ' + FileName, mtError, [mbOK],0);
    except on E:EInOutError do
      MessageDlg('Save aborted with error: ' + IntToStr(E.ErrorCode), mtError, [mbOK], 0);
    end;
  finally
    CloseFile(OpenFile);
  end;
end;


//****************************************************************************
// PrintMemo:
// This procedure read contents from Memo and prints it
// uses default printer.
procedure PrintMemo(MemoName : TMemo; FileName : string);
var
  OpenFile : TextFile;   // The text file
  Counter : integer;     // Loop counter
begin
  AssignPrn(OpenFile);   // unit QPrinters Assign text file to PRN
  Rewrite(OpenFile);     // Open it
  try
    try
      for Counter := 0 to MemoName.Lines.Count - 1 do
        Writeln(OpenFile,MemoName.Lines[Counter]);
    except on E:EInOutError do
      MessageDlg('Can Not Print error: ' + IntToStr(E.ErrorCode)
       , mtError, [mbOK], 0);
    end;
  finally
    CloseFile(OpenFile);
  end;
end;


//****************************************************************************
// EraseFile:
// Delete a file from the hard drive
procedure EraseFile(FileName : string);
var OpenFile : TextFile;   // The text file
begin
 if FileExists(FileName ) then begin
   AssignFile(OpenFile, FileName);    // Associate OpenFile with file name
   try
     Reset(OpenFile);                 // Open it without clobbering it
     CloseFile(openfile);
     Erase(Openfile);
     MessageDlg(FileName + ' ! DELETED ', mtInformation, [mbOK], 0);
   except on E:EInOutError do
     MessageDlg('Can Not ERASE error: ' + IntToStr(E.ErrorCode), mtError, [mbOK], 0);
   end;
 end
 else
   MessageDlg('ERROR ! ' + FileName + ' ! Not Found', mtError, [mbOK], 0);
end;


end. // end unit
