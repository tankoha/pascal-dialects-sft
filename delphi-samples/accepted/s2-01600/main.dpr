program TestFloatFormatter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, FloatFormatter in 'FloatFormatter.pas';

var
  Values: TList<Double>;
  CSVStr: string;
begin
  Values := TList<Double>.Create;
  try
    Values.Add(3.14159);
    Values.Add(2.71828);
    Values.Add(1.41421);
    CSVStr := TFloatFormatter.FormatFloatsToCSV<Double>(Values);
    Writeln(CSVStr);
  finally
    Values.Free;
  end;
end.
