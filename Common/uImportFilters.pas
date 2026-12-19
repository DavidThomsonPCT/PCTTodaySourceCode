// this unit contains string formatting routines to deal with proper names
// conforming to business logic for inbound database data 
// Created By: Dennis Dean 5/11/06
unit uImportFilters;

interface
uses SysUtils, StrUtils;

function RemoveStringPeriods(strIn: String): String;
function RemoveStringSpaces(strIn: String): String;
function RemoveStringApostrophes(strIn: String): String;
function RemoveStringCommas(strIn: String): String;
function ReplaceAndWithAmpersand(strIn: String): String;
function CapitalizeNames(strIn: String): String;

function FormatInitials(strIn: String): String;
function FormatHyphen(strIn: String): String;

function FormatProperNames(strIn: String): String;  // call above functions
function FormatCompanyName(strIn: String): String;  // normalize name

function FormatPhoneNumber(strIn: String): String;

function AbbreviateStreetSuffix(strIn: String): String;

implementation


//***************************************************************************
// Normalizes a company name to match business logic
// cascade... operate on result.
//***************************************************************************
function FormatCompanyName(strIn: String): String;
begin
  if strIn = '' then
    exit;
  Result := strIn;

  // if contains company & incorporated only change incorporated
  if (Pos('COMPANY', UpperCase(strIn)) > 0) AND 
     (Pos('INCORPORATED', UpperCase(strIn)) > 0) then 
    StringReplace(Result, 'INCORPORATED', 'Inc.', [rfReplaceAll,rfIgnoreCase])
  // company
  else if Pos('COMPANY', UpperCase(strIn)) > 0 then
    StringReplace(Result, 'COMPANY', 'Co.', [rfReplaceAll,rfIgnoreCase])
  else if Pos('CO', UpperCase(strIn)) > 0 then
    StringReplace(Result, 'CO', 'Co.', [rfReplaceAll,rfIgnoreCase]) 
  // incorporated  
  else if Pos('INCORPORATED', UpperCase(StrIn)) > 0 then
    StringReplace(Result, 'INCORPORATED', 'Inc.', [rfReplaceAll,rfIgnoreCase])
  // corporation  
  else if Pos('CORPORATION', UpperCase(strIn)) > 0 then
    StringReplace(Result, 'CORPORATION', 'Corp.', [rfReplaceAll,rfIgnoreCase])
  else if Pos('CORP', UpperCase(strIn)) > 0 then
    StringReplace(Result, 'CORPORATION', 'Corp.', [rfReplaceAll,rfIgnoreCase])
  // assoc, const, div, bros  
  else if Pos('ASSOC.', UpperCase(strIn)) > 0 then
    StringReplace(Result, 'ASSOC', 'Associates', [rfReplaceAll,rfIgnoreCase])
  else if Pos('CONST.', UpperCase(strIn)) > 0 then
    StringReplace(Result, 'CONST', 'Construction', [rfReplaceAll,rfIgnoreCase])
  else if Pos('DIV.', UpperCase(strIn)) > 0 then
    StringReplace(Result, 'DIV', 'Division', [rfReplaceAll,rfIgnoreCase])
  else if Pos('BROS.', UpperCase(strIn)) > 0 then
    StringReplace(Result, 'BROS.', 'Brothers', [rfReplaceAll,rfIgnoreCase]);

  Result := FormatHyphen(Result);  // handle hypens 
end;


//***************************************************************************
// Formats Proper Names using these routines
//***************************************************************************
function FormatProperNames(strIn: String): String;
begin
  if strIn = '' then
    exit;
//  Result := RemoveStringPeriods(StrIn);  // Removed on 6/27/08: new rules
  Result := RemoveStringSpaces(strIn);    
  Result := RemoveStringApostrophes(Result);
  Result := RemoveStringCommas(Result);
  Result := ReplaceAndWithAmpersand(Result);
  Result := CapitalizeNames(Result);
  Result := FormatInitials(Result);
end;



//***************************************************************************
// Abbreviate the street suffix
// 
//***************************************************************************
function AbbreviateStreetSuffix(strin: String): String;
begin
  if strIn = '' then
    exit;
  // Avenue
  if (Pos('AVENUE', UpperCase(strIn)) > 0) then 
    StringReplace(Result, 'AVENUE', 'Ave.', [rfReplaceAll,rfIgnoreCase])
  else if (Pos('AV', UpperCase(strIn)) > 0) then 
    StringReplace(Result, 'AV', 'Ave.', [rfReplaceAll,rfIgnoreCase])
  else if (Pos('AVE', UpperCase(strIn)) > 0) then 
    StringReplace(Result, 'AVE', 'Ave.', [rfReplaceAll,rfIgnoreCase])      
  // Boulevard  
  else if (Pos('BOULEVARD', UpperCase(strIn)) > 0) then
    StringReplace(Result, 'BOULEVARD', 'Blvd.', [rfReplaceAll,rfIgnoreCase])    
  else if (Pos('BOUL', UpperCase(strIn)) > 0) then    
    StringReplace(Result, 'BOUL', 'Blvd.', [rfReplaceAll,rfIgnoreCase])    
  // Circle
  else if (Pos('CIRCLE', UpperCase(strIn)) > 0) then
    StringReplace(Result, 'CIRCLE', 'Cir.', [rfReplaceAll,rfIgnoreCase])
  else if (Pos('CIR', UpperCase(strIn)) > 0) then 
    StringReplace(Result, 'CIR', 'Cir.', [rfReplaceAll,rfIgnoreCase])
  // Court  
  else if (Pos('COURT', UpperCase(strIn)) > 0) then
    StringReplace(Result, 'COURT', 'Ct.', [rfReplaceAll,rfIgnoreCase])
  else if (Pos('CT', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'CT', 'Ct.', [rfReplaceAll,rfIgnoreCase])
  // Drive
  else if (Pos('DRIVE', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'CRIVE', 'Dr.', [rfReplaceAll,rfIgnoreCase])
  else if (Pos('DRV', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'DRV', 'Dr.', [rfReplaceAll,rfIgnoreCase])
  // Lane      
  else if (Pos('LANE', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'LANE', 'Ln.', [rfReplaceAll,rfIgnoreCase])
  else if (Pos('LN', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'LN', 'Ln.', [rfReplaceAll,rfIgnoreCase])
  else if (Pos('LA', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'LA', 'Ln.', [rfReplaceAll,rfIgnoreCase])    
  // Parkway
  else if (Pos('PARKWAY', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'PARKWAY', 'Pkwy.', [rfReplaceAll,rfIgnoreCase])    
  else if (Pos('PARKWY', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'PARKWY', 'Pkwy.', [rfReplaceAll,rfIgnoreCase])      
  else if (Pos('PKWAY', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'PKWAY', 'Pkwy.', [rfReplaceAll,rfIgnoreCase])      
  else if (Pos('PKWY', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'PKWY', 'Pkwy.', [rfReplaceAll,rfIgnoreCase])      
  else if (Pos('PKY', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'PKY', 'Pkwy.', [rfReplaceAll,rfIgnoreCase]) 
  // Place
  else if (Pos('PLACE', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'PLACE', 'Pl.', [rfReplaceAll,rfIgnoreCase]) 
  else if (Pos('PL', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'PL', 'Pl.', [rfReplaceAll,rfIgnoreCase]) 
  // Road
  else if (Pos('ROAD', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'ROAD', 'Rd.', [rfReplaceAll,rfIgnoreCase]) 
  else if (Pos('RD', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'RD', 'Rd.', [rfReplaceAll,rfIgnoreCase]) 
  // Street
  else if (Pos('STREET', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'STREET', 'St.', [rfReplaceAll,rfIgnoreCase]) 
  else if (Pos('ST', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'ST', 'St.', [rfReplaceAll,rfIgnoreCase]) 
  // Terrace  
  else if (Pos('TERRACE', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'TERRACE', 'Ter.', [rfReplaceAll,rfIgnoreCase]) 
  else if (Pos('TERR', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'TERR', 'Ter.', [rfReplaceAll,rfIgnoreCase]) 
  else if (Pos('TER', UpperCase(strIn)) > 0)  then
    StringReplace(Result, 'TER', 'Ter.', [rfReplaceAll,rfIgnoreCase]) 
end;



//***************************************************************************
// add periods to initials w/space between 
// ie: "J.H. Smith" or "JH Smith" would return "J. H. Smith"
//***************************************************************************
function FormatInitials(strIn: String): String;
var sTmp: String;
begin
  if strIn = '' then
    exit;
  Result := strIn;
  // first two letters together (format proper names)
  if strIn[3] = ' ' then begin  // space at 3rd position
    sTmp := Copy(strIn, 1, 1) + '. '+ Copy(strIn, 2, 1) + '. ';
    sTmp := sTmp + Copy(strIn, 4, Length(strIn));
    Result := Trim(sTmp);
  end;
end;


//***************************************************************************
// format a phone number
// with or without area code.
//***************************************************************************
function FormatPhoneNumber(strIn: String): String;
begin 
  Result := strIn;  // default result  
  if strIn = '' then
    exit;
  if Pos('(', strIn) <> 0 then   // already formatted
    exit;
  // includes area code  
  if Length(strIn) > 7 then begin    
    if Pos('-', strIn) = 0 then
      Result := '(' + Copy(strIn,1,3) + ') ' + Copy(strIn,4,3) + '-' + Copy(strIn,7,4)
    else  
      Result := '(' + Copy(strIn,1,3) + ') ' + Copy(strIn,4,Length(strIn));
  end
  else  // no area code
    if Pos('-', strIn) <> 0 then
      Result := Copy(strIn,1,3) + '-' + Copy(strIn,4,4)     
    else
      Result := strIn;  
end;


//***************************************************************************
// make sure there is a space before and after a hyphen
// ie: Barrow-Wheel = Barrow - Wheel
//***************************************************************************
function FormatHyphen(strIn: String): String;
var sTmp: String;
    iDashPos: Integer;
    bChanged: Boolean;
begin
  if strIn = '' then
    exit;
  // check space before dash
  if strIn[Pos('-', strIn)-1] <> ' ' then begin
    sTmp := Copy(Result, 1, Pos('-', strIn) - 1);
    sTmp := sTmp + ' -';
    bChanged := True;
  end;  

  // check space after dash
  if strIn[Pos('-', strIn)+1] <> ' ' then begin
    sTmp := Copy(Result, Pos('-', strIn) + 1);
    sTmp := sTmp + '- ';
    sTmp := Copy(Result, Pos('-', StrIn) + 1);
    bChanged := True;
  end;  

  if bChanged then
    Result := strIn; 
end;



//***************************************************************************
// remove ANY periods in a string... like the periods that follow initials
// ie: "J.H. Smith" would return "JH Smith"
//***************************************************************************
function RemoveStringPeriods(strIN: String): String;
var k, istrlen: integer;
    sTmp: String;
begin
  if strIn = '' then
    exit;
  Result := strIn;
  if Pos('.', strIn) = 0 then
    exit;
  SetLength(stmp,Length(strIn));
  sTmp := DupeString(' ', Length(strIn));
  istrlen := Length(strIN);
  k := 1;
  while k <= istrlen do begin
    if strIn[k] = '.' then begin       // if char is a period
      Delete(strIn, k , 1);            // delete it
      istrlen := Length(strIN);        // resize string
      Dec(k);
    end
    else
      sTmp[k] := strIN[k];

    Inc(k);
  end;
  
  Result := Trim(sTmp);
end;

//***************************************************************************
// remove any spaces between single letters in a string... like the spaces 
// between individual letters.
// ie: "J H Smith" would return "JH Smith"
//***************************************************************************
function RemoveStringSpaces(strIn: String): String;
var i, istrlen: integer;
   sTmp: String;
begin
  if strIn = '' then
    exit;
  SetLength(stmp,Length(strIn));
  stmp := DupeString(' ', Length(strIn));
  i := 1;
  istrlen := Length(strIN);

  while i <= istrlen do begin
    if i = Length(strIn) then begin            // if at end
      sTmp[i] := StrIn[i]                      // just copy it
    end
    else if strIn[i] = ' ' then begin          // if this char is space
      if (i + 2 <= Length(strIn)) then begin   // and char exists after next
        if (strIn[i+2] = ' ') AND (strIn[i+1] <> '&') then begin // and char after next is space
          Delete(strIn, i , 1);                // delete the period
          Dec(istrlen);
          sTmp[i] := StrIn[i];
          Dec(i);
        end
        else
          sTmp[i] := strIN[i];
      end
      else
        sTmp[i] := strIN[i];
    end
    else
      sTmp[i] := strIN[i];

    Inc(i);
  end;

  Result := Trim(sTmp);
end;


//***************************************************************************
// remove ANY apostrophes in a string... 
// ie: "John's" would return "Johns"
//***************************************************************************
function RemoveStringApostrophes(strIN: String): String;
var k, istrlen: integer;
    sTmp: String;
begin
  if strIn = '' then
    exit;
  SetLength(stmp,Length(strIn));
  sTmp := DupeString(' ', Length(strIn));
  istrlen := Length(strIN);
  k := 1;
  while k <= istrlen do begin  
    //             ' (LOW)                  ' (HI)
    if (strIn[k] = Chr(39)) OR (strIn[k] = Chr(146)) then begin       // if char is an apostrophe
      Delete(strIn, k , 1);            // delete it
      istrlen := Length(strIN);        // resize string
      Dec(k);
    end
    else
      sTmp[k] := strIN[k];

    Inc(k);
  end;
  
  Result := Trim(sTmp);
end;



//***************************************************************************
// remove ANY commas and apostrophes in a string... 
// ie: "John, Inc" would return "John Inc"
//***************************************************************************
function RemoveStringCommas(strIN: String): String;
var k, istrlen: integer;
    sTmp: String;
begin
  if strIn = '' then
    exit;
  Result := strIn;
  if Pos(',', strIn) = 0 then
    exit;
  SetLength(stmp,Length(strIn));
  sTmp := DupeString(' ', Length(strIn));
  istrlen := Length(strIN);
  k := 1;
  while k <= istrlen do begin  
    if (strIn[k] = Chr(44)) then begin       // if char is an apostrophe
      Delete(strIn, k , 1);            // delete it
      istrlen := Length(strIN);        // resize string
      Dec(k);
    end
    else
      sTmp[k] := strIN[k];

    Inc(k);
  end;
  
  Result := Trim(sTmp);
end;



//***************************************************************************
// Replace the word AND (upper or lower) with the ampersand character
//***************************************************************************
function ReplaceAndWithAmpersand(strIn: String): String;
var iPos: integer;
begin
  if strIn = '' then
    exit;
  Result := StrIn;
  // do we have an AND?
  iPos   := Pos(' AND ', strIn);
  if iPos = 0 then
    iPos := Pos(' And ', strIn);
  if iPos = 0 then
    iPos := Pos(' and ', strIn);
  if iPos = 0 then
    exit;

  // change to ampersand
  Result := Copy(strIn, 0, iPos);
  Result := Result + '& ';
  Result := Result + Copy(strIn, iPos + 5, Length(strIn));
  Trim(Result);
end;


//***************************************************************************
// Capitalize the first character of each name/word in a string
// ie: "the company" would return "The Company"
// *** should run AFTER remove periods and spaces
//***************************************************************************
function CapitalizeNames(strIn: String): String;
var
  i: integer;
  sUpper: String;
begin
  if strIn = '' then exit;

  Result := StrIn;
  sUpper := UpperCase(strIn);

  for i := 1 to Length(strIN) do
  begin
    if i = 1 then strIN[1] := sUpper[1];
    if strIN[i] = ' ' then strIN[i+1] := sUpper[i+1];
  end;
  Result := Trim(strIn); 
end;



end. // end unit
