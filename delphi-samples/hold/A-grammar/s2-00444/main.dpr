program CountUniqueElements;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Types;

type
  TColor = (Red, Green, Blue);
  TIntegerSet = set of Integer;
  TColorSet = set of TColor;
  TIntegerSetHelper = class
  public
    class function CountUnique(const SetValue: TIntegerSet): Integer;
  end;

{ TIntegerSetHelper }

class function TIntegerSetHelper.CountUnique(const SetValue: TIntegerSet): Integer;
var
  EnumSet: TColorSet;
  Color: TColor;
begin
  Result := 0;
  EnumSet := [];
  for Color in SetValue do
    EnumSet := EnumSet + TColor(Color);
  Result := EnumSet.Count;
end;

var
  Colors: TIntegerSet;
begin
  Colors := [Ord(Red), Ord(Green), Ord(Blue), Ord(Red), Ord(Green)];
  Writeln(TIntegerSetHelper.CountUnique(Colors));
end.
