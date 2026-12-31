program PrimeChecker;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TNumberChecker = record
    class function IsPrime(Value: Integer): Boolean;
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
  N: Integer;
begin
  while not Eof do
  begin
    ReadLn(N);
    if IOResult <> 0 then
      Break;
    if TNumberChecker.IsPrime(N) then
      Writeln('prime')
    else
      Writeln('not prime');
  end;
end.
