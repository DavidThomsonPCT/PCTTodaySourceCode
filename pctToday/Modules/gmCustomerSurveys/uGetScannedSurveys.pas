unit uGetScannedSurveys;

interface

procedure GetScannedSurveys;

implementation

uses
  DB, udmADOMPCS, ADODB, Forms, JvSearchFiles, StFileOp, Sysutils, StrUtils;

procedure GetScannedSurveys;
var
  qryPDF: TADOQuery;
  sSurveyID: String;
  I,
  iTest: Integer;
  FileSearch: TJvSearchFiles;
  FileOp: TStFileOperation;
const
  SURVEY_FOLDER: String = '\\pctdc1\Surveys';
  SURVEY_INBOUND_FOLDER: String = '\\pctdc1\Surveys\Inbound';
  FILE_PREFIX: String = 'SUR';
begin
  //get scanned surveys
  qryPDF:= TADOQuery.Create(Application);
  FileSearch:= TJvSearchFiles.Create(Application);
  FileOp:= TStFileOperation.Create(Application);
  try
    qryPDF.Connection:= dmADOMPCS.dbMPCS;
    with FileSearch do begin
      Files.Clear;
      FileParams.FileMask:= FILE_PREFIX + '*.PDF';
      FileParams.SearchTypes:= FileParams.SearchTypes + [stFileMask];
      DirOption:= doExcludeSubDirs;
      RootDirectory:= SURVEY_INBOUND_FOLDER;
      Search;
      for I := 0 to Files.Count - 1 do begin
        sSurveyID:= UpperCase(ChangeFileExt(ExtractFileName(Files[I]), ''));
        if POS(FILE_PREFIX, sSurveyID) = 1 then
          sSurveyID:= RightStr(sSurveyID, (Length(sSurveyID) - Length(FILE_PREFIX)))
        else
          Continue;

        {if Pos('SCAN', UpperCase(sSurveyID)) > 0 then  //forgot to change file name @ scanner
          Continue; }

        try
          iTest:= StrToInt(sSurveyID);
        except on E: Exception do
          Continue;  //not an integer, will bomb query
        end;{}

        with qryPDF do begin
          Close;
          SQL.Clear;
          SQL.Add('SELECT * FROM CustomerSurveys WHERE ID = ' + sSurveyID);
          Open;
          if not Eof then begin
            if FieldByName('FormLink').IsNull then begin
              with FileOp do begin
                Operation:= fopMove;
                Destination:= SURVEY_FOLDER;
                SourceFiles.Clear;
                SourceFiles.Add(Files[I]);
                Execute;
              end;
              Edit;
              FieldValues['FormLink']:= SURVEY_FOLDER + '\' + ExtractFileName(Files[I]);
              Post;
            end;
          end;
          Close;
        end;
        Application.ProcessMessages;
      end;
    end;
  finally
    qryPDF.Free;
    FileSearch.Free;
    FileOp.Free;
  end;
end;

end.
