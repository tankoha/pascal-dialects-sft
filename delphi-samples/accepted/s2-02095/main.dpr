program ColorSet;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TColor = (Red, Green, Blue, Yellow, White, Black);
  TColorSet = set of TColor;

procedure PrintColor(C: TColor);
begin
  case C of
    Red: WriteLn('Red');
    Green: WriteLn('Green');
    Blue: WriteLn('Blue');
    Yellow: WriteLn('Yellow');
    White: WriteLn('White');
    Black: WriteLn('Black');
  end;
end;

procedure AddColorToSet(var S: TColorSet; C: TColor);
begin
  S := S + [C];
end;

procedure PrintColorsInSet(S: TColorSet);
var
  C: TColor;
begin
  for C in S do
    PrintColor(C);
end;

var
  Colors: TColorSet;
  C: TColor;
begin
  PrintColor(Red);
  Colors := [];
  AddColorToSet(Colors, Green);
  AddColorToSet(Colors, Blue);
  PrintColorsInSet(Colors);
end.
