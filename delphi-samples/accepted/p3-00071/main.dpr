program StringStats;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TStringStats<T> = record
    Length: Integer;
    DigitCount: Integer;
    UppercaseCount: Integer;
  end;

var
  Stats: TStringStats<string>;
  S: string;
  I: Integer;
  C: Char;
begin
  S := 'Hello123World';
  Stats.Length := Length(S);
  Stats.DigitCount := 0;
  Stats.UppercaseCount := 0;
  for I := 1 to Length(S) do
  begin
    C := S[I];
    if C in ['0'..'9'] then
      Inc(Stats.DigitCount)
    else if C in ['A'..'Z'] then
      Inc(Stats.UppercaseCount);
  end;

  WriteLn('String: ', S);
  WriteLn('Length: ', Stats.Length);
  WriteLn('Digits: ', Stats.DigitCount);
  WriteLn('Uppercase: ', Stats.UppercaseCount);
end.
