program ColorSets;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo;

type
  TColor = (Red, Green, Blue);

var
  Set1: set of TColor = [Red, Green];
  Set2: set of TColor = [Green, Blue];
  Union: set of TColor;
  Intersection: set of TColor;
  Difference: set of TColor;
begin
  Union := Set1 + Set2;
  Intersection := Set1 * Set2;
  Difference := Set1 - Set2;

  for var C in Union do
    WriteLn('Union: ', GetEnumName(TypeInfo(TColor), Ord(C)));

  for var C in Intersection do
    WriteLn('Intersection: ', GetEnumName(TypeInfo(TColor), Ord(C)));

  for var C in Difference do
    WriteLn('Difference: ', GetEnumName(TypeInfo(TColor), Ord(C)));
end.
