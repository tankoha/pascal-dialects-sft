program ShapesDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math, System.TypInfo;

type
  TColor = (Red, Green, Blue);

  Shape = class
  private
    FWidth, FHeight: Single;
    FColor: TColor;
  public
    constructor Create(AWidth, AHeight: Single);
    function Area: Single; virtual;
    property Color: TColor read FColor write FColor;
  end;

  Rectangle = class(Shape)
  end;

  Circle = class(Shape)
  public
    function Area: Single; override;
  end;

{ Shape }

constructor Shape.Create(AWidth, AHeight: Single);
begin
  FWidth := AWidth;
  FHeight := AHeight;
  FColor := TColor(Random(3));
end;

function Shape.Area: Single;
begin
  Result := FWidth * FHeight;
end;

{ Rectangle }

{ Circle }

function Circle.Area: Single;
begin
  Result := Pi * FWidth * FHeight / 4;
end;

var
  shapes: array of Shape;
  i: Integer;
begin
  Randomize(42); // Fixed seed for consistent output
  SetLength(shapes, 2);
  shapes[0] := Rectangle.Create(3, 4);
  shapes[1] := Circle.Create(5, 0);

  for i := 0 to High(shapes) do
  begin
    Writeln('Area: ', shapes[i].Area:0:2);
    Writeln('Color: ', GetEnumName(TypeInfo(TColor), Ord(shapes[i].Color)));
  end;

  for i := 0 to High(shapes) do
    shapes[i].Free;
end.
