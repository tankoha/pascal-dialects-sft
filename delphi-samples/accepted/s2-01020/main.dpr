program TestColors;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, ColorsUnit;

var
  Colors: TColorSet;
begin
  Colors := [Red, Blue];
  Writeln(TColorsHelper.ApplyColors('Sample Text', Colors));
end.
