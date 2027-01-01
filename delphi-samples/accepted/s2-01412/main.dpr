program PrimeChecker;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  PrimeChecker = class
  public
    function IsPrime(number: Integer): Boolean;
  end;

{ PrimeChecker }

function PrimeChecker.IsPrime(number: Integer): Boolean;
var
  i: Integer;
begin
  if number < 2 then
    Exit(False);

  for i := 2 to number - 1 do
    if number mod i = 0 then
      Exit(False);

  Result := True;
end;

var
  checker: PrimeChecker;
  printPrimes: procedure;
begin
  checker := PrimeChecker.Create;
  try
    printPrimes := procedure
    var
      i: Integer;
    begin
      for i := 2 to 100 do
        if checker.IsPrime(i) then
          Writeln(i);
    end;
    printPrimes();
  finally
    checker.Free;
  end;
end.
