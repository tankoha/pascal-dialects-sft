program GeometryDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IFigure = interface
    function Area: Double;
  end;

  NegativeSizeException = class(Exception)
  end;

  Rectangle = class(TInterfacedObject, IFigure)
  private
    FWidth, FHeight: Double;
  public
    constructor Create(Width, Height: Double);
    function Area: Double;
  end;

  Circle = class(TInterfacedObject, IFigure)
  private
    FRadius: Double;
  public
    constructor Create(Radius: Double);
    function Area: Double;
  end;

{ Rectangle }

constructor Rectangle.Create(Width, Height: Double);
begin
  if (Width < 0) or (Height < 0) then
    raise NegativeSizeException.Create('Width or Height cannot be negative');
  FWidth := Width;
  FHeight := Height;
end;

function Rectangle.Area: Double;
begin
  Result := FWidth * FHeight;
end;

{ Circle }

constructor Circle.Create(Radius: Double);
begin
  if Radius < 0 then
    raise NegativeSizeException.Create('Radius cannot be negative');
  FRadius := Radius;
end;

function Circle.Area: Double;
begin
  Result := Pi * FRadius * FRadius;
end;

var
  Rect: IFigure;
  Circ: IFigure;
begin
  Rect := Rectangle.Create(5, 3);
  Writeln('Rectangle area: ', Rect.Area:0:2);

  Circ := Circle.Create(4);
  Writeln('Circle area: ', Circ.Area:0:2);

  try
    Rect := Rectangle.Create(-2, 3);
  except
    on E: NegativeSizeException do
      Writeln('Error: ', E.Message);
  end;

  try
    Circ := Circle.Create(-1);
  except
    on E: NegativeSizeException do
      Writeln('Error: ', E.Message);
  end;
end.
