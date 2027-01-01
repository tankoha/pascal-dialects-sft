program PrimeSum;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TRange = record
    A, B: Integer;
  end;

function IsPrime(N: Integer): Boolean;
var
  I: Integer;
begin
  if N < 2 then
    Result := False
  else if N = 2 then
    Result := True
  else if N mod 2 = 0 then
    Result := False
  else
  begin
    Result := True;
    for I := 3 to Trunc(Sqrt(N)) + 1 do
    begin
      if N mod I = 0 then
      begin
        Result := False;
        Break;
      end;
    end;
  end;
end;

var
  Range: TRange;
  Sum: Integer;
  I: Integer;
begin
  Range.A := 2;
  Range.B := 10;

  if Range.A > Range.B then
  begin
    Writeln('Invalid range: A must be less than or equal to B.');
    Exit;
  end;

  Sum := 0;
  for I := Range.A to Range.B do
    if IsPrime(I) then
      Sum := Sum + I;

  Writeln('Sum of primes in [', Range.A, ', ', Range.B, '] = ', Sum);
end.
