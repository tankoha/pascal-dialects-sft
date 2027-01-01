program ColorManager;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo;

type
  TColor = (Red, Green, Blue);
  TColorSet = set of TColor;

  TColorManager = class
  public
    procedure ProcessColors(const Colors: TColorSet);
  end;

{ TColorManager }

procedure TColorManager.ProcessColors(const Colors: TColorSet);
var
  Color: TColor;
begin
  for Color in Colors do
    WriteLn(GetEnumName(TypeInfo(TColor), Ord(Color)));
end;

var
  Manager: TColorManager;
  ColorSet: TColorSet;
begin
  Manager := TColorManager.Create;
  try
    ColorSet := [Red, Green];
    Manager.ProcessColors(ColorSet);
  finally
    Manager.Free;
  end;
end.
