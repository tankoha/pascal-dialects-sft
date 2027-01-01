program SumDigitsProgram;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

function SumDigits(const S: string): Integer;
var
  i: Integer;
  c: Char;
begin
  Result := 0;
  for i := 0 to Length(S) - 1 do
  begin
    c := S[i];
    if c in ['0'..'9'] then
      Result := Result + (Ord(c) - Ord('0'));
  end;
end;

var
  testStrings: array[0..3] of string;
begin
  testStrings[0] := 'a1b2c3';
  testStrings[1] := '12345';
  testStrings[2] := 'abc';
  testStrings[3] := '0';

  for var s in testStrings do
    Writeln('Sum of digits in "', s, '": ', SumDigits(s));
end.
