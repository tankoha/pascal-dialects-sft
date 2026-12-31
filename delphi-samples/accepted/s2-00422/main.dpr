program PointManager;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TPoint = record
    X, Y: Double;
    function Distance: Double;
  end;

  TPointManager = class
  private
    FPoint: TPoint;
  public
    constructor Create(X, Y: Double);
    procedure Scale;
    function GetDistance: Double;
  end;

{ TPoint }

function TPoint.Distance: Double;
begin
  Result := Sqrt(X * X + Y * Y);
end;

{ TPointManager }

constructor TPointManager.Create(X, Y: Double);
begin
  FPoint.X := X;
  FPoint.Y := Y;
end;

procedure TPointManager.Scale;
begin
  FPoint.X := FPoint.X * 2;
  FPoint.Y := FPoint.Y * 2;
end;

function TPointManager.GetDistance: Double;
begin
  Result := FPoint.Distance;
end;

var
  manager: TPointManager;
begin
  manager := TPointManager.Create(3, 4);
  try
    manager.Scale;
    Writeln(Format('%0.2f', [manager.GetDistance]));
  finally
    manager.Free;
  end;
end.
