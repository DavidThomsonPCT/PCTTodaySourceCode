unit uHandleQuotes;

interface

uses
  StrUtils;

function HandleQuotes(InStr: String): String;

implementation

(*******************************************************************************
Function: HandleQuotes
  Recursive function which replaces all instances of ' with '' (two single
  quote marks) so that when words like Jim's are passed to a SQL query, for
  instance, the query does not error out.

Parameters:
  InStr: String - string to be parsed

Returns:
  String - parsed string

See Also:
*******************************************************************************)
function HandleQuotes(InStr: String): String;
var
  First, Second: string;
  Position, StrLength: Integer;
begin
  Position:= Pos('''', InStr);
  StrLength:= Length(InStr);
  if Position = 0 then begin
    Result:= InStr;
    exit;
  end;
  First:= LeftStr(InStr, Position - 1) + '''' + '''';
  Second:= HandleQuotes(RightStr(InStr ,(StrLength - Position)));
  Result:= First + Second;
end;

end.
 