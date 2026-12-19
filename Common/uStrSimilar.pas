unit uStrSimilar;

interface

uses
  Math, SysUtils;

function StrSimilar (s1, s2: string): Integer;

implementation

(*******************************************************************************
Function: StrSimilar
  Comparison function using fuzzy logic to see how close 2 string are to each
  other.  If strings are nothing alike, ie: one string is empty and the other
  is not, 0 is returned.  If both strings are exactly the same, 100 is returned.
  Based upon how close they are, a number somewhere in between will be returned.

Parameters:
  s1, s2 of type string

Returns:
  integer between 0 and 100 inclusive.

*******************************************************************************)
function StrSimilar (s1, s2: string): Integer;
var hit: Integer; // Number of identical chars
    p1, p2: Integer; // Position count
    l1, l2: Integer; // Length of strings
    pt: Integer; // for counter
    diff: Integer; // unsharp factor
    hstr: string; // help var for swapping strings
    // Array shows if position is already tested
    test: array [1..255] of Boolean;
begin
  if (Length(s1) = 0) or (Length(s2) = 0) then begin   //ADDED BY KC 7/6/06
    Result := 0;                                       //ADDED BY KC 7/6/06
    exit;                                              //ADDED BY KC 7/6/06
  end;                                                 //ADDED BY KC 7/6/06
  s1:= UpperCase(s1);                                  //ADDED BY KC 6/13/07
  s2:= UpperCase(s2);                                  //ADDED BY KC 6/13/07
 // Test Length and swap, if s1 is smaller
 // we alway search along the longer string
 if Length(s1) < Length(s2) then begin
  hstr:= s2; s2:= s1; s1:= hstr;
 end;
 // store length of strings to speed up the function
 l1:= Length (s1);
 l2:= Length (s2);
 p1:= 1; p2:= 1; hit:= 0;
 // calc the unsharp factor depending on the length
 // of the strings. Its about a third of the length
 diff:= Max (l1, l2) div 3 + ABS (l1 - l2);
 // init the test array
 for pt:= 1 to l1 do test[pt]:= False;
 // loop through the string
 repeat
  // position tested?
  if not test[p1] then begin
   // found a matching character?
   if (s1[p1] = s2[p2]) and (ABS(p1-p2) <= diff) then begin
    test[p1]:= True;
    Inc (hit); // increment the hit count
    // next positions
    Inc (p1); Inc (p2);
    if p1 > l1 then p1:= 1;
   end else begin
    // Set test array
    test[p1]:= False;
    Inc (p1);
    // Loop back to next test position if end of the string
    if p1 > l1 then begin
     while (p1 > 1) and not (test[p1]) do Dec (p1);
     Inc (p2)
    end;
   end;
  end else begin
   Inc (p1); 
   // Loop back to next test position if end of string
   if p1 > l1 then begin
    repeat Dec (p1); until (p1 = 1) or test[p1];
    Inc (p2);
   end;
  end;
 until p2 > Length(s2);
 // calc procentual value
 Result:= 100 * hit DIV l1;
end;

end.
 