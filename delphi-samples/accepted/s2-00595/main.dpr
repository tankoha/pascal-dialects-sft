program PrimeSum;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPrimeSet = set of 2..100;

function IsPrime(N: Integer): Boolean;
var
  I: Integer;
begin
  if N < 2 then
    Exit(False);
  for I := 2 to Trunc(Sqrt(N)) do
    if N mod I = 0 then
      Exit(False);
  Result := True;
end;

var
  I: Integer;
  Sum: Integer;
  Primes: TPrimeSet;
begin
  Sum := 0;
  Primes := [];
  for I := 2 to 100 do
  begin
    if IsPrime(I) then
    begin
      Include(Primes, I);
      Sum := Sum + I;
    end;
  end;
  Writeln(Sum);
end.
