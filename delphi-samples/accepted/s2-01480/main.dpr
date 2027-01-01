program HexConverterDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, HexConverter;

var
  Converter: THexConverter;
begin
  Converter := THexConverter.Create;
  try
    Converter.ConvertAndPrint;
  finally
    Converter.Free;
  end;
end.
