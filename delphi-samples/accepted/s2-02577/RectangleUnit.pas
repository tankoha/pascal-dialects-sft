unit RectangleUnit;

interface

uses
  System.SysUtils;

type
  Shape = class
  public
    function Area: Double; virtual;
  end;

  Rectangle = class(Shape)
  private
    FWidth, FHeight: Double;
  public
    constructor Create(Width, Height: Double);
    function Area: Double; override;
    function ToString: string;
  end;

implementation

{ Shape }

function Shape.Area: Double;
begin
  Result := 0;
end;

{ Rectangle }

constructor Rectangle.Create(Width, Height: Double);
begin
  FWidth := Width;
  FHeight := Height;
end;

function Rectangle.Area: Double;
begin
  Result := FWidth * FHeight;
end;

function Rectangle.ToString: string;
begin
  Result := Format('Rectangle with area %.2f', [Area]);
end;

end.
