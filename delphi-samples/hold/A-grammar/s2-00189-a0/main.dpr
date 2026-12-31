program RomanNumeralConverter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  RomanNumeralConverter = class
  public
    function Convert(s: string): Integer;
  end;

{ RomanNumeralConverter }

function RomanNumeralConverter.Convert(s: string): Integer;
var
  values: array[0..6] of Integer;
  i: Integer;
  total: Integer;
  chars: TArray<string>;
begin
  chars := s.ToUpper.Split([' '])[0];
  SetLength(values, chars.Length);
  for i := 0 to High(chars) do
  begin
    case chars[i][1] of
      'I': values[i] := 1;
      'V': values[i] := 5;
      'X': values[i] := 10;
      'L': values[i] := 50;
      'C': values[i] := 100;
      'D': values[i] := 500;
      'M': values[i] := 1000;
    end;
  end;

  total := 0;
  for i := 0 to High(values) do
  begin
    if (i < High(values)) and (values[i] < values[i + 1]) then
      total := total - values[i]
    else
      total := total + values[i];
  end;

  Result := total;
end;

var
  converter: RomanNumeralConverter;
begin
  converter := RomanNumeralConverter.Create;
  try
    Writeln(converter.Convert('MCMXCIV')); // 1994
  finally
    converter.Free;
  end;
end.
