program ConverterDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Converter = class
  public
    function Convert(Input: Double): Double; virtual; abstract;
    procedure PrintResult(Input: Double);
  end;

  TemperatureConverter = class(Converter)
  public
    function Convert(Input: Double): Double; override;
  end;

procedure Converter.PrintResult(Input: Double);
begin
  WriteLn(Input:0:2, ' = ', Convert(Input):0:2);
end;

function TemperatureConverter.Convert(Input: Double): Double;
begin
  Result := (Input - 32) * 5 / 9;
end;

var
  TempConverter: TemperatureConverter;
begin
  TempConverter := TemperatureConverter.Create;
  try
    // Convert and print 98.6°F to °C
    TempConverter.PrintResult(98.6);
  finally
    TempConverter.Free;
  end;
end.
