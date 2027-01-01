program ShapesDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Math;

type
  IShape = interface
    function Area: Double;
    procedure Draw;
  end;

  Circle = class(TInterfacedObject, IShape)
  private
    FRadius: Double;
  public
    constructor Create(Radius: Double);
    function Area: Double;
    procedure Draw;
  end;

  Square = class(TInterfacedObject, IShape)
  private
    FSide: Double;
  public
    constructor Create(Side: Double);
    function Area: Double;
    procedure Draw;
  end;

  Triangle = class(TInterfacedObject, IShape)
  private
    FA, FB, FC: Double;
  public
    constructor Create(A, B, C: Double);
    function Area: Double;
    procedure Draw;
  end;

{ Circle }

constructor Circle.Create(Radius: Double);
begin
  FRadius := Radius;
end;

function Circle.Area: Double;
begin
  Result := FRadius * FRadius * 2 * PI;
end;

procedure Circle.Draw;
begin
  WriteLn('Circle with radius ', FRadius:0:2);
end;

{ Square }

constructor Square.Create(Side: Double);
begin
  FSide := Side;
end;

function Square.Area: Double;
begin
  Result := FSide * FSide;
end;

procedure Square.Draw;
begin
  WriteLn('Square with side ', FSide:0:2);
end;

{ Triangle }

constructor Triangle.Create(A, B, C: Double);
begin
  FA := A;
  FB := B;
  FC := C;
end;

function Triangle.Area: Double;
var
  S: Double;
begin
  S := (FA + FB + FC) / 2;
  Result := Sqrt(S * (S - FA) * (S - FB) * (S - FC));
end;

procedure Triangle.Draw;
begin
  WriteLn('Triangle with sides ', FA:0:2, ', ', FB:0:2, ', ', FC:0:2);
end;

var
  Shapes: TList<IShape>;
  S: IShape;
begin
  Shapes := TList<IShape>.Create;
  try
    Shapes.Add(Circle.Create(5));
    Shapes.Add(Square.Create(4));
    Shapes.Add(Triangle.Create(3, 4, 5));

    for var S in Shapes do
      S.Draw;
  finally
    Shapes.Free;
  end;
end.
