unit uAppParams;
{ Mechanism for loading an applications parameters into a list
and retrieveing a param value y param name
Author: Dennis Dean
Date: 3/5/06
}

interface
uses classes, forms, uAppLog;

procedure LoadAppParameters;
function GetParamValue(sParamName: String): String;  overload;

implementation
var slAppParamsList: TStringList;
    AppLog: TLogfile;

//---------------------------------------------------------------------------
// load the parameters into a list
//---------------------------------------------------------------------------
procedure LoadAppParameters;
var slAppParamsList: TStringList;
    i: Integer;
begin
  if AppLog = nil then
    AppLog := TLogFile.Create(Application);

  AppLog.Msg := '  Enter uAppParams.LoadAppParameters';
  slAppParamsList := TStringList.Create;
  for i := 0 to ParamCount - 1 do begin// Iterate
    slAppParamsList.Add(ParamStr(i));
    AppLog.Msg := '    Added cmd param: ' + ParamStr(i);
  end;

  AppLog.Msg := '  Exit uAppParams.LoadAppParameters';
end;


//---------------------------------------------------------------------------
// retrieve a parameters value by parameter name
//---------------------------------------------------------------------------
function GetParamValue(sParamName: String): String;
var
  I: Integer;
  S: string;
begin
  AppLog.Msg := '  Enter uAppParams.GetParamValue('+ sParamName+')';
  Result := '';   // default empty string

  with slAppParamsList do begin
    for I := 0 to paramCount - 1 do begin    // Iterate
      if Pos('=', s) > 0 then begin
        if Copy(sParamName, 0, Pos('=',sParamName)) = sparamName then begin
          s := slAppParamsList[i];
          Result := Copy(s, Pos('=',s)+1, Length(s));
        end;
      end; //if
      Application.ProcessMessages;
    end;    // for
  end;    // with
  AppLog.Msg := '  Exit uAppParams.GetParamValue('+ sParamName+')';
end;



end.
