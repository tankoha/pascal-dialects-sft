program OddDigits;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  N: Integer;
  S: string;
  Count: Integer;
  I: Integer;
begin
  ReadLn(N);
  S := IntToStr(N);
  Count := 0;
  for I := 1 to Length(S) do
    if (S[I] = '1') or (S[I] = '3') or (S[I] = '5') or (S[I] = '7') or (S[I] = '9') then
      Inc(Count);
  WriteLn(Count);
end.
