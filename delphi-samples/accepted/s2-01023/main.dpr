program RectangleArea;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  IShape = interface
  ['{6A4B8B10-1234-5678-9ABC-DEF012345678}']
    function GetArea: Double;
  end;

  TRectangle = class(TInterfacedObject, IShape)
  private
    FWidth: Double;
    FHeight: Double;
  public
    constructor Create(AWidth, AHeight: Double);
    function GetArea: Double;
    property Width: Double read FWidth;
    property Height: Double read FHeight;
  end;

constructor TRectangle.Create(AWidth, AHeight: Double);
begin
  FWidth := AWidth;
  FHeight := AHeight;
end;

function TRectangle.GetArea: Double;
begin
  Result := FWidth * FHeight;
end;

var
  shapes: TList<IShape>;
  rect: IShape;
begin
  shapes := TList<IShape>.Create;
  try
    rect := TRectangle.Create(10.0, 5.0);
    shapes.Add(rect);
    for var shape in shapes do
      Writeln('Area: ', Format('%.1f', [shape.GetArea]));
  finally
    shapes.Free;
  end;
end.
