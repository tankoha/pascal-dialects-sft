program ShapeAreas;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IShape = interface
  ['{B7535030-3016-47D8-99A6-3B3A3E8C57A8}']
    function GetName: string;
    function Area: Double;
  end;

  Rectangle = class(TInterfacedObject, IShape)
  private
    FWidth, FHeight: Double;
  public
    constructor Create(AWidth, AHeight: Double);
    function GetName: string;
    function Area: Double;
  end;

  Circle = class(TInterfacedObject, IShape)
  private
    FRadius: Double;
  public
    constructor Create(ARadius: Double);
    function GetName: string;
    function Area: Double;
  end;

{ Rectangle }

constructor Rectangle.Create(AWidth, AHeight: Double);
begin
  FWidth := AWidth;
  FHeight := AHeight;
end;

function Rectangle.GetName: string;
begin
  Result := 'Rectangle';
end;

function Rectangle.Area: Double;
begin
  Result := FWidth * FHeight;
end;

{ Circle }

constructor Circle.Create(ARadius: Double);
begin
  FRadius := ARadius;
end;

function Circle.GetName: string;
begin
  Result := 'Circle';
end;

function Circle.Area: Double;
begin
  Result := 3.14159 * FRadius * FRadius;
end;

var
  Shapes: TArray<IShape>;
  I: Integer;
begin
  Shapes := [Rectangle.Create(4, 5), Circle.Create(3)];
  for I := 0 to High(Shapes) do
  begin
    Writeln('Shape: ', Shapes[I].GetName);
    Writeln('Area: ', Shapes[I].Area:0:2);
  end;
end.
