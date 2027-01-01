unit RectangleIntersection;

interface

uses
  System.SysUtils;

type
  TRectangle = record
    Top, Left, Right, Bottom: Integer;
  end;

  TRectangleUtils = class
    class function Intersects(A, B: TRectangle): Boolean; static;
  end;

implementation

{ TRectangleUtils }

class function TRectangleUtils.Intersects(A, B: TRectangle): Boolean; static;
begin
  Result := (A.Right > B.Left) and (A.Left < B.Right) and (A.Bottom > B.Top) and (A.Top < B.Bottom);
end;

end.
