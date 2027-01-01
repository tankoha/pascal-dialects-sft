program PrimeNumbers;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  Number = class
  public
    function IsPrime(Value: Integer): Boolean; virtual;
  end;

  PrimeChecker = class(Number)
  public
    function IsPrime(Value: Integer): Boolean; override;
  end;

function Number.IsPrime(Value: Integer): Boolean;
begin
  Result := False;
end;

function PrimeChecker.IsPrime(Value: Integer): Boolean;
var
  I: Integer;
begin
  if Value < 2 then
    Result := False
  else if Value = 2 then
    Result := True
  else if Value mod 2 = 0 then
    Result := False
  else
  begin
    Result := True;
    for I := 3 to Trunc(Sqrt(Value)) + 1 do
      if Value mod I = 0 then
      begin
        Result := False;
        Break;
      end;
  end;
end;

var
  N: Integer;
  Checker: PrimeChecker;
  I: Integer;
  Primes: TStringList;
begin
  N := 20;
  Checker := PrimeChecker.Create;
  try
    Primes := TStringList.Create;
    try
      for I := 2 to N do
        if Checker.IsPrime(I) then
          Primes.Add(IntToStr(I));

      Writeln(Primes.CommaText);
    finally
      Primes.Free;
    end;
  finally
    Checker.Free;
  end;
end.
