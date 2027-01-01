unit Shapes;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Math;

type
  IShape = interface
    ['{55223C6E-654D-4F2D-BE9C-7D32E1F5E6A2}']
    function GetArea: Double;
  end;

  Circle = class(TInterfacedObject, IShape)
  private
    FRadius: Double;
  public
    constructor Create(Radius: Double);
    function GetArea: Double;
  end;

  Rectangle = class(TInterfacedObject, IShape)
  private
    FWidth, FHeight: Double;
  public
    constructor Create(Width, Height: Double);
    function GetArea: Double;
  end;

implementation

{ Circle }

constructor Circle.Create(Radius: Double);
begin
  FRadius := Radius;
end;

function Circle.GetArea: Double;
begin
  Result := PI * FRadius * FRadius;
end;

{ Rectangle }

constructor Rectangle.Create(Width, Height: Double);
begin
  FWidth := Width;
  FHeight := Height;
end;

function Rectangle.GetArea: Double;
begin
  Result := FWidth * FHeight;
end;

end.
