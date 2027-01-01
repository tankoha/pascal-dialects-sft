unit ColorsUnit;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  TColor = (Red, Green, Blue);

  TColorSet = set of TColor;

  TColorsHelper = record
    class function ApplyColors(const Text: string; Colors: TColorSet): string; static;
  end;

implementation

{ TColorsHelper }

class function TColorsHelper.ApplyColors(const Text: string; Colors: TColorSet): string; static;
var
  ColorStr: string;
begin
  if Red in Colors then
    ColorStr := 'Red';
  if Green in Colors then
  begin
    if ColorStr <> '' then
      ColorStr := ColorStr + ', ';
    ColorStr := ColorStr + 'Green';
  end;
  if Blue in Colors then
  begin
    if ColorStr <> '' then
      ColorStr := ColorStr + ', ';
    ColorStr := ColorStr + 'Blue';
  end;

  Result := 'Text with colors: ' + ColorStr + ' [' + Text + ']';
end;

end.
