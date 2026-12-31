program ShapeDrawing;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IDrawable = interface
    procedure Draw;
  end;

  EInvalidShape = class(Exception)
  end;

  Circle = class(TInterfacedObject, IDrawable)
  private
    FRadius: Integer;
  public
    constructor Create(Radius: Integer);
    procedure Draw;
  end;

  Square = class(TInterfacedObject, IDrawable)
  private
    FSide: Integer;
  public
    constructor Create(Side: Integer);
    procedure Draw;
  end;

{ Circle }

constructor Circle.Create(Radius: Integer);
begin
  if Radius <= 0 then
    raise EInvalidShape.Create('Radius must be positive');
  FRadius := Radius;
end;

procedure Circle.Draw;
begin
  WriteLn('Drawing a circle with radius ', FRadius);
end;

{ Square }

constructor Square.Create(Side: Integer);
begin
  if Side <= 0 then
    raise EInvalidShape.Create('Side must be positive');
  FSide := Side;
end;

procedure Square.Draw;
begin
  WriteLn('Drawing a square with side ', FSide);
end;

var
  Shapes: array[0..1] of IDrawable;
begin
  Shapes[0] := Circle.Create(5);
  Shapes[1] := Square.Create(3);

  for var S in Shapes do
  try
    S.Draw;
  except
    on E: EInvalidShape do
      WriteLn('Error: ', E.Message);
  end;
end.
