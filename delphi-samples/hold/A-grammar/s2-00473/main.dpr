program Rounding;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TRounder = record
    class function Round(value: Double; decimals: Integer): Double; static;
  end;

class function TRounder.Round(value: Double; decimals: Integer): Double;
var
  factor: Double;
begin
  if decimals < 0 then
    raise Exception.Create('Decimals must be non-negative');
  factor := 10 ** decimals;
  Result := Round(value * factor) / factor;
end;

var
  value: Double;
  decimals: Integer;
begin
  try
    // Valid cases
    value := 3.14159;
    decimals := 2;
    Writeln('Rounded value: ', TRounder.Round(value, decimals));

    value := 10.0;
    decimals := 0;
    Writeln('Rounded value: ', TRounder.Round(value, decimals));

    // Invalid cases (will raise exceptions)
    value := 'abc';
    decimals := 2;
    Writeln('Rounded value: ', TRounder.Round(value, decimals));
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
