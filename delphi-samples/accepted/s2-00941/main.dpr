program ParseDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Math;

type
  ParseError = class(Exception);

  TConverter<T> = reference to function(const S: string): T;

  TUtils = class
  public
    class function Parse<T>(const S: string; Converter: TConverter<T>): T;
  end;

class function TUtils.Parse<T>(const S: string; Converter: TConverter<T>): T;
begin
  try
    Result := Converter(S);
  except
    on E: Exception do
      raise ParseError.Create('Parse failed: ' + E.Message);
  end;
end;

var
  IntValue: Integer;
  FloatValue: Double;
begin
  try
    IntValue := TUtils.Parse<Integer>('123', function(const S: string): Integer
      begin
        Result := StrToInt(S);
      end);
    Writeln('Integer: ', IntValue);
    FloatValue := TUtils.Parse<Double>('45.67', function(const S: string): Double
      begin
        Result := StrToFloat(S);
      end);
    Writeln('Double: ', FloatValue:0:2);
    // Uncomment to test error handling
    // IntValue := TUtils.Parse<Integer>('abc', function(const S: string): Integer
    //   begin
    //     Result := StrToInt(S);
    //   end);
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
