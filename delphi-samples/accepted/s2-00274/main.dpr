program RectangleArea;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IShape = interface
    function Area: Integer;
  end;

  TRectangle = class(TInterfacedObject, IShape)
  private
    FWidth, FHeight: Integer;
  public
    constructor Create(AWidth, AHeight: Integer);
    function Area: Integer;
  end;

  ENegativeDimension = class(Exception)
  end;

constructor TRectangle.Create(AWidth, AHeight: Integer);
begin
  if (AWidth < 0) or (AHeight < 0) then
    raise ENegativeDimension.Create('Width and height must be positive');
  FWidth := AWidth;
  FHeight := AHeight;
end;

function TRectangle.Area: Integer;
begin
  Result := FWidth * FHeight;
end;

var
  Rect: IShape;
begin
  try
    Rect := TRectangle.Create(5, 3);
    Writeln('Area: ', Rect.Area);
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
