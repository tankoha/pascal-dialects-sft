program First100Primes;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  PrimeChecker = class
  public
    class function IsPrime(n: Integer): Boolean;
  end;

{ PrimeChecker }

class function PrimeChecker.IsPrime(n: Integer): Boolean;
var
  i: Integer;
begin
  if n <= 1 then
    Exit(False);
  if n = 2 then
    Exit(True);
  if n mod 2 = 0 then
    Exit(False);
  for i := 3 to Trunc(Sqrt(n)) + 1 do
    if n mod i = 0 then
      Exit(False);
  Result := True;
end;

var
  primes: TList<Integer>;
  num: Integer;
begin
  primes := TList<Integer>.Create;
  try
    num := 2;
    while primes.Count < 100 do
    begin
      if PrimeChecker.IsPrime(num) then
        primes.Add(num);
      Inc(num);
    end;

    for var i := 0 to primes.Count - 1 do
    begin
      if i > 0 then
        Write(' ');
      Write(primes[i]);
    end;
    Writeln;
  finally
    primes.Free;
  end;
end.
