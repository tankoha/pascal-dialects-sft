program RectangleAreas;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  EInvalidInput = class(Exception);

var
  Count: Integer;
  TotalArea: Integer;
  i: Integer;
begin
  try
    ReadLn(Count);
    if Count < 0 then
      raise EInvalidInput.Create('Negative count');

    TotalArea := 0;
    for i := 0 to Count - 1 do
    begin
      var Width, Height: Integer;
      ReadLn(Width);
      ReadLn(Height);
      if (Width < 0) or (Height < 0) then
        raise EInvalidInput.Create('Negative dimension');
      var Area := Width * Height;
      Writeln('Area of rectangle ', i + 1, ': ', Area);
      TotalArea := TotalArea + Area;
    end;
    Writeln('Total area: ', TotalArea);
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
