program Shapes;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TShape = class
  public
    function Area: Integer; virtual; abstract;
    function Describe: string; virtual;
  end;

  TSquare = class(TShape)
  private
    FSide: Integer;
  public
    constructor Create(Side: Integer);
    function Area: Integer; override;
    function Describe: string; override;
  end;

  TRectangle = class(TShape)
  private
    FWidth, FHeight: Integer;
  public
    constructor Create(Width, Height: Integer);
    function Area: Integer; override;
    function Describe: string; override;
  end;

{ TShape }

function TShape.Describe: string;
begin
  Result := 'area ' + Area.ToString;
end;

{ TSquare }

constructor TSquare.Create(Side: Integer);
begin
  FSide := Side;
end;

function TSquare.Area: Integer;
begin
  Result := FSide * FSide;
end;

function TSquare.Describe: string;
begin
  Result := 'square, ' + inherited Describe;
end;

{ TRectangle }

constructor TRectangle.Create(Width, Height: Integer);
begin
  FWidth := Width;
  FHeight := Height;
end;

function TRectangle.Area: Integer;
begin
  Result := FWidth * FHeight;
end;

function TRectangle.Describe: string;
begin
  Result := inherited Describe;
end;

var
  shapes: array of TShape;
  totalArea: Integer;
begin
  shapes := [TSquare.Create(4), TRectangle.Create(3, 5), TSquare.Create(2)];
  try
    totalArea := 0;
    for var shape in shapes do
    begin
      Writeln(shape.Describe);
      totalArea := totalArea + shape.Area;
    end;
    Writeln('Total: ', totalArea);
  finally
    for var shape in shapes do
      shape.Free;
  end;
end.
