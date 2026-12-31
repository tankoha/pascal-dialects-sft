program PrimeChecker;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TNumberChecker = record
    class function IsPrime(Value: Integer): Boolean; static;
  end;

class function TNumberChecker.IsPrime(Value: Integer): Boolean;
var
  I: Integer;
begin
  if Value < 2 then
    Exit(False);
  Result := True;
  for I := 2 to Trunc(Sqrt(Value)) do
    if Value mod I = 0 then
    begin
      Result := False;
      Exit;
    end;
end;

var
  Numbers: array of Integer;
  I: Integer;
begin
  Numbers := [2, 4, 5, 13, 17];
  for I := Low(Numbers) to High(Numbers) do
    if TNumberChecker.IsPrime(Numbers[I]) then
      Writeln('prime')
    else
      Writeln('not prime');
end.
