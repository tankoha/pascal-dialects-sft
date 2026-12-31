program RomanNumeralConverter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  RomanNumeralConverter = class
  public
    function Convert(s: string): Integer;
  end;

{ RomanNumeralConverter }

function RomanNumeralConverter.Convert(s: string): Integer;
var
  i: Integer;
  total: Integer;
  upperStr: string;
begin
  upperStr := s.ToUpper;
  total := 0;

  for i := 1 to upperStr.Length do
  begin
    case upperStr[i] of
      'I': total := total + 1;
      'V': total := total + 5;
      'X': total := total + 10;
      'L': total := total + 50;
      'C': total := total + 100;
      'D': total := total + 500;
      'M': total := total + 1000;
    end;
  end;

  for i := 1 to upperStr.Length - 1 do
  begin
    case upperStr[i] of
      'I':
        begin
          if (upperStr[i + 1] = 'V') then total := total - 2;
          if (upperStr[i + 1] = 'X') then total := total - 2;
        end;
      'X':
        begin
          if (upperStr[i + 1] = 'L') then total := total - 20;
          if (upperStr[i + 1] = 'C') then total := total - 20;
        end;
      'C':
        begin
          if (upperStr[i + 1] = 'D') then total := total - 200;
          if (upperStr[i + 1] = 'M') then total := total - 200;
        end;
    end;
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
