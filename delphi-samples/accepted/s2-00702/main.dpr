program RectangleCalculator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TRectangle = record
    Width, Height: Integer;
  end;

  TRectangleList = class
  private
    FRectangles: TList<TRectangle>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(const Rect: TRectangle);
    function GetRectangles: TList<TRectangle>;
    function Count: Integer;
  end;

constructor TRectangleList.Create;
begin
  FRectangles := TList<TRectangle>.Create;
end;

destructor TRectangleList.Destroy;
begin
  FRectangles.Free;
  inherited;
end;

procedure TRectangleList.Add(const Rect: TRectangle);
begin
  FRectangles.Add(Rect);
end;

function TRectangleList.GetRectangles: TList<TRectangle>;
begin
  Result := FRectangles;
end;

function TRectangleList.Count: Integer;
begin
  Result := FRectangles.Count;
end;

var
  Rectangles: TRectangleList;
  Rect: TRectangle;
begin
  Rectangles := TRectangleList.Create;
  try
    Rect.Width := 5; Rect.Height := 3; Rectangles.Add(Rect);
    Rect.Width := 4; Rect.Height := 6; Rectangles.Add(Rect);
    Rect.Width := 7; Rect.Height := 7; Rectangles.Add(Rect);

    for var i := 0 to Rectangles.Count - 1 do
    begin
      Rect := Rectangles.GetRectangles[i];
      Writeln('Rectangle ', i + 1, ': Width = ', Rect.Width, ', Height = ', Rect.Height);
      Writeln('Area = ', Rect.Width * Rect.Height);
      Writeln('Perimeter = ', 2 * (Rect.Width + Rect.Height));
    end;
  finally
    Rectangles.Free;
  end;
end.
