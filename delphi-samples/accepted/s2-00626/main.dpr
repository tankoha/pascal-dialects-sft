program ShapeDrawing;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  Shape = class
  public
    procedure Draw; virtual;
  end;

  Circle = class(Shape)
  public
    procedure Draw; override;
  end;

  Rectangle = class(Shape)
  public
    procedure Draw; override;
  end;

{ Shape }

procedure Shape.Draw;
begin
  WriteLn('Drawing a shape');
end;

{ Circle }

procedure Circle.Draw;
begin
  inherited;
  WriteLn('Drawing a circle');
end;

{ Rectangle }

procedure Rectangle.Draw;
begin
  inherited;
  WriteLn('Drawing a rectangle');
end;

var
  shapes: TList<Shape>;
  currentShape: Shape;
begin
  shapes := TList<Shape>.Create;
  try
    shapes.Add(Circle.Create);
    shapes.Add(Rectangle.Create);
    for var i := 0 to shapes.Count - 1 do
    begin
      currentShape := shapes[i];
      try
        currentShape.Draw;
      finally
        currentShape.Free;
      end;
    end;
  finally
    shapes.Free;
  end;
end.
