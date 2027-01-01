program NumberChecker;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  InvalidNumberException = class(Exception)
  end;

  TNumberChecker = class
    procedure CheckNumber(N: Integer);
  end;

procedure TNumberChecker.CheckNumber(N: Integer);
begin
  if N mod 2 = 0 then
    Writeln('Even: ', N)
  else
    Writeln('Odd: ', N);
end;

var
  Checker: TNumberChecker;
  Numbers: array[0..2] of string;
  N: Integer;
begin
  Numbers[0] := '4';
  Numbers[1] := '3';
  Numbers[2] := 'abc';

  Checker := TNumberChecker.Create;
  try
    for var I := 0 to High(Numbers) do
    begin
      try
        if not TryStrToInt(Numbers[I], N) then
          raise InvalidNumberException.Create('Invalid number')
        else
          Checker.CheckNumber(N);
      except
        on E: InvalidNumberException do
          Writeln('Error: Invalid number');
      end;
    end;
  finally
    Checker.Free;
  end;
end.
