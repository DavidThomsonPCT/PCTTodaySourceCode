(******************************************************************************
*  useful Windows routines                                                    *
******************************************************************************)
unit uWindowsStuff;

interface

uses  Windows;

function GetLoginName: string;                 { returns Windows OS Login name }

implementation

function GetLoginName: string;
{
  DESCRIPTION:  use Windows API GetUserName to return logged-in user
  PARAMETERS:   n/a
  BY:  Stan Lieberson (from Internet forum)  29 Sep 2009
  NOTES:  n/a
}
var
  buffer : array[0..255] of Char;
  size   : DWord;
begin
  size := 256;
  if GetUserName(buffer,size) then Result := buffer else Result := ''
end;

end.
