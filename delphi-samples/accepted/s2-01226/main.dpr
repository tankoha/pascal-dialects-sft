program RectangleShapeDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TRectangle = record
    Width, Height: Integer;

    function Area: Integer;
    function Perimeter: Integer;
  end;

  TShape = class
  public
    function Describe: string; virtual;
  end;

  TRectangleShape = class(TShape)
  private
    FRect: TRectangle;
  public
    constructor Create(Width, Height: Integer);
    function Describe: string; override;
  end;

{ TRectangle }

function TRectangle.Area: Integer;
begin
  Result := Width * Height;
end;

function TRectangle.Perimeter: Integer;
begin
  Result := 2 * (Width + Height);
end;

{ TShape }

function TShape.Describe: string;
begin
  Result := 'A generic shape';
end;

{ TRectangleShape }

constructor TRectangleShape.Create(Width, Height: Integer);
begin
  inherited Create;
  FRect.Width := Width;
  FRect.Height := Height;
end;

function TRectangleShape.Describe: string;
begin
  Result := Format('A rectangle of %d x %d: area=%d, perimeter=%d',
    [FRect.Width, FRect.Height, FRect.Area, FRect.Perimeter]);
end;

var
  Shape: TRectangleShape;
begin
  Shape := TRectangleShape.Create(3, 4);
  try
    Writeln(Shape.Describe);
  finally
    Shape.Free;
  end;
end.
