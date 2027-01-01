program CircleArea;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  Shape = class
  public
    function Area: Double; virtual;
  end;

  Circle = class(Shape)
  private
    FRadius: Double;
  public
    constructor Create(Radius: Double);
    function Area: Double; override;
  end;

{ Shape }

function Shape.Area: Double;
begin
  Result := 0.0;
end;

{ Circle }

constructor Circle.Create(Radius: Double);
begin
  inherited Create;
  FRadius := Radius;
end;

function Circle.Area: Double;
begin
  Result := Pi * FRadius * FRadius;
end;

var
  C: Circle;
begin
  C := Circle.Create(5.0);
  try
    Writeln('Area: ', C.Area:0:2);
  finally
    C.Free;
  end;
end.
