program PolymorphicFunctionReferences;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Shape = class
  public
    function Area: Double; virtual; abstract;
  end;

  Circle = class(Shape)
  private
    FRadius: Double;
  public
    constructor Create(Radius: Double);
    function Area: Double; override;
  end;

  Square = class(Shape)
  private
    FSide: Double;
  public
    constructor Create(Side: Double);
    function Area: Double; override;
  end;

  TAreaFunc = reference to function(const S: Shape): Double;

function CalculateArea(const S: Shape; AreaFunc: TAreaFunc): Double;
begin
  Result := AreaFunc(S);
end;

{ Shape }

{ Circle }

constructor Circle.Create(Radius: Double);
begin
  inherited Create;
  FRadius := Radius;
end;

function Circle.Area: Double;
begin
  Result := 3.1415926535 * FRadius * FRadius;
end;

{ Square }

constructor Square.Create(Side: Double);
begin
  inherited Create;
  FSide := Side;
end;

function Square.Area: Double;
begin
  Result := FSide * FSide;
end;

var
  CircleArea, SquareArea: Double;
  CircleInstance, SquareInstance: Shape;
begin
  CircleInstance := Circle.Create(5);
  try
    CircleArea := CalculateArea(CircleInstance, function(const S: Shape): Double
      begin
        Result := S.Area;
      end);
    Writeln('Circle area: ', CircleArea:0:2);
  finally
    CircleInstance.Free;
  end;

  SquareInstance := Square.Create(4);
  try
    SquareArea := CalculateArea(SquareInstance, function(const S: Shape): Double
      begin
        Result := S.Area;
      end);
    Writeln('Square area: ', SquareArea:0:2);
  finally
    SquareInstance.Free;
  end;
end.
