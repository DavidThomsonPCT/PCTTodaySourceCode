unit uSaveGrid;

interface

uses
  classes, sysutils, cxGridCustomTableView, cxGridCustomView, dialogs, System.UITypes;

procedure SaveGridConfiguration(SentGridView: TcxCustomGridTableView); overload;
procedure SaveGridConfiguration(SentGridView: TcxCustomGridTableView; sPath: String); overload;
procedure LoadGridConfiguration(SentGridView: TcxCustomGridTableView); overload;
procedure LoadGridConfiguration(SentGridView: TcxCustomGridTableView; sPath: String); overload;

implementation

uses StrUtils;

procedure SaveGridConfiguration(SentGridView: TcxCustomGridTableView);
var
  fsGridStream: TFileStream;
begin
  fsGridStream:= TFileStream.Create('\\pctshare\pcti$\Applications\File Streams\' + SentGridView.Name + '.dat', fmCreate);
  SentGridView.StoreToStream(fsGridStream, [gsoUseFilter, gsoUseSummary]);
  FreeAndNil(fsGridStream);
end;

procedure SaveGridConfiguration(SentGridView: TcxCustomGridTableView; sPath: String);
var
  fsGridStream: TFileStream;
begin
  if RightStr(sPath, 1) <> '\' then
    sPath:= sPath + '\';
    
  fsGridStream:= TFileStream.Create(sPath + SentGridView.Name + '.dat', fmCreate);
  SentGridView.StoreToStream(fsGridStream, [gsoUseFilter, gsoUseSummary]);
  FreeAndNil(fsGridStream);
end;

procedure LoadGridConfiguration(SentGridView: TcxCustomGridTableView); overload;
var
  fsGridStream: TFileStream;
begin
  SentGridView.DataController.Filter.Clear;
  try
    fsGridStream := TFileStream.Create('\\pctshare\pcti$\Applications\File Streams\' + SentGridView.Name + '.dat', fmOpenRead);
    SentGridView.RestoreFromStream(fsGridStream, True, True, [gsoUseFilter, gsoUseSummary]);
    FreeAndNil(fsGridStream);
  except
    on EFOpenError do begin
      MessageDlg('Error opening grid configuration file.  This grid cannot be ' +
                'loaded.  Please report this error to the IT department for ' +
                'repair.', mtError, [mbOK],0);
      //MessageBox(WindowHandle,'Error opening grid configuration file.  This grid cannot be loaded.  Please report this error to the IT department for repair.','File Not Found',MB_ICONERROR);
    end;
  end;
end;

procedure LoadGridConfiguration(SentGridView: TcxCustomGridTableView; sPath: String); overload;
var
  fsGridStream: TFileStream;
begin
  if RightStr(sPath, 1) <> '\' then
    sPath:= sPath + '\';
  SentGridView.DataController.Filter.Clear;
  try
    fsGridStream := TFileStream.Create(sPath + SentGridView.Name + '.dat', fmOpenRead);
    SentGridView.RestoreFromStream(fsGridStream, True, True, [gsoUseFilter, gsoUseSummary]);
    FreeAndNil(fsGridStream);
  except
    on EFOpenError do begin
      MessageDlg('Error opening grid configuration file.  This grid cannot be ' +
                'loaded.  Please report this error to the IT department for ' +
                'repair.', mtError, [mbOK],0);
      //MessageBox(WindowHandle,'Error opening grid configuration file.  This grid cannot be loaded.  Please report this error to the IT department for repair.','File Not Found',MB_ICONERROR);
    end;
  end;
end;

end.
 