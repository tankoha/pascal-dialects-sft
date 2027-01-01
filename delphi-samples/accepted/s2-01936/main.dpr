program FloatingPrecision;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

function FormatPrecision(Value: Double; Precision: Integer): string;
begin
  Result := Format('%.' + IntToStr(Precision) + 'f', [Value]);
end;

var
  Value: Double;
begin
  Value := 123.456789;
  Writeln('Original value: ', Value:0:9);
  Writeln('Precision 2: ', FormatPrecision(Value, 2));
  Writeln('Precision 4: ', FormatPrecision(Value, 4));
  Writeln('Precision 6: ', FormatPrecision(Value, 6));
end.
