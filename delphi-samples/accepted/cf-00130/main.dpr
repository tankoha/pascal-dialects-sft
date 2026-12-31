program TriangleAreas;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  IShape = interface
    function Name: string;
    function Area: Double;
  end;

  EBadTriangle = class(Exception);

  TTriangle = class(TInterfacedObject, IShape)
  private
    FSide1, FSide2, FSide3: Double;
  public
    constructor Create(Side1, Side2, Side3: Double);
    function Name: string;
    function Area: Double;
  end;

{ TTriangle }

constructor TTriangle.Create(Side1, Side2, Side3: Double);
begin
  if (Side1 + Side2 <= Side3) or (Side1 + Side3 <= Side2) or (Side2 + Side3 <= Side1) then
    raise EBadTriangle.Create('impossible triangle');
  FSide1 := Side1;
  FSide2 := Side2;
  FSide3 := Side3;
end;

function TTriangle.Name: string;
begin
  Result := 'triangle';
end;

function TTriangle.Area: Double;
var
  S: Double;
begin
  S := (FSide1 + FSide2 + FSide3) / 2;
  Result := Sqrt(S * (S - FSide1) * (S - FSide2) * (S - FSide3));
end;

var
  Triangle: IShape;
begin
  try
    Triangle := TTriangle.Create(3, 4, 5);
    Writeln(Triangle.Name + ': ' + Format('%6.2f', [Triangle.Area]));
  except
    on E: Exception do
      Writeln('Error: ' + E.Message);
  end;

  try
    Triangle := TTriangle.Create(1, 2, 5);
    Writeln(Triangle.Name + ': ' + Format('%6.2f', [Triangle.Area]));
  except
    on E: Exception do
      Writeln('Error: ' + E.Message);
  end;

  try
    Triangle := TTriangle.Create(5, 5, 6);
    Writeln(Triangle.Name + ': ' + Format('%6.2f', [Triangle.Area]));
  except
    on E: Exception do
      Writeln('Error: ' + E.Message);
  end;
end.
