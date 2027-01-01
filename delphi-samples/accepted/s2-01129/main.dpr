program RectangleTable;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TRectangle = class
  private
    FWidth, FHeight: Integer;
  public
    constructor Create(AWidth, AHeight: Integer);
    function Area: Integer;
    function Perimeter: Integer;
  end;

{ TRectangle }

constructor TRectangle.Create(AWidth, AHeight: Integer);
begin
  FWidth := AWidth;
  FHeight := AHeight;
end;

function TRectangle.Area: Integer;
begin
  Result := FWidth * FHeight;
end;

function TRectangle.Perimeter: Integer;
begin
  Result := 2 * (FWidth + FHeight);
end;

var
  Rectangles: TList<TRectangle>;
  R: TRectangle;
begin
  Rectangles := TList<TRectangle>.Create;
  try
    Rectangles.Add(TRectangle.Create(5, 10));
    Rectangles.Add(TRectangle.Create(3, 7));
    Rectangles.Add(TRectangle.Create(8, 8));

    Writeln('Width  Height  Area  Perimeter');
    Writeln('-----  ------  ----  ---------');
    for var I := 0 to Rectangles.Count - 1 do
    begin
      R := Rectangles[I];
      try
        Writeln(R.FWidth:6, R.FHeight:7, R.Area:5, R.Perimeter:11);
      finally
        R.Free;
      end;
    end;
  finally
    Rectangles.Free;
  end;
end.
