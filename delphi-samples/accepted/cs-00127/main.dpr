program ColorSetDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TColor = (Red, Green, Blue);
  TColorSet = set of TColor;

function ContainsColor(aColors: TColorSet; aColor: TColor): Boolean;
begin
  Result := aColor in aColors;
end;

var
  Colors1, Colors2: TColorSet;
begin
  Colors1 := [Red, Blue];
  Colors2 := [Green];

  Writeln('Colors1 contains Red: ', ContainsColor(Colors1, Red));
  Writeln('Colors1 contains Green: ', ContainsColor(Colors1, Green));
  Writeln('Colors1 contains Blue: ', ContainsColor(Colors1, Blue));
  Writeln('Colors2 contains Green: ', ContainsColor(Colors2, Green));
end.
