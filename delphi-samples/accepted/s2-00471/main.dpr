program InterfaceDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  IShape = interface
    function Area: Double;
  end;

  IDrawable = interface
    procedure Draw;
  end;

  Circle = class(TInterfacedObject, IShape)
  private
    FRadius: Double;
  public
    constructor Create(Radius: Double);
    function Area: Double;
  end;

  Rectangle = class(TInterfacedObject, IDrawable)
  private
    FWidth, FHeight: Double;
  public
    constructor Create(Width, Height: Double);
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

{ Rectangle }

constructor Rectangle.Create(Width, Height: Double);
begin
  FWidth := Width;
  FHeight := Height;
end;

procedure Rectangle.Draw;
begin
  // 匿名メソッドを使用してDrawを実装
  WriteLn('Rectangle: Width = ', FWidth:0:2, ', Height = ', FHeight:0:2);
end;

var
  CircleObj: IShape;
  RectangleObj: IDrawable;
begin
  CircleObj := Circle.Create(5);
  RectangleObj := Rectangle.Create(3, 4);
  try
    RectangleObj.Draw;
  finally
    CircleObj := nil;
    RectangleObj := nil;
  end;
end.
