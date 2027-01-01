unit RectangleUnit;

interface

type
  TRectangle = record
    Width, Height: Integer;
    class function Area(R: TRectangle): Integer; static;
  end;

implementation

class function TRectangle.Area(R: TRectangle): Integer; static;
begin
  Result := R.Width * R.Height;
end;

end.
