program CoordinateList;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TCoordinate = record
    X, Y: Integer;
  end;

  ERangeError = class(Exception);

var
  Coordinates: TList<TCoordinate>;
  C: TCoordinate;
  I: Integer;
begin
  Coordinates := TList<TCoordinate>.Create;
  try
    for I := 1 to 3 do
    begin
      case I of
        1: begin C.X := 1001; C.Y := 0; end;
        2: begin C.X := 100; C.Y := 200; end;
        3: begin C.X := 300; C.Y := -1001; end;
      end;

      try
        if (C.X < -1000) or (C.X > 1000) or (C.Y < -1000) or (C.Y > 1000) then
          raise ERangeError.CreateFmt('Coordinate (%d, %d) out of range', [C.X, C.Y])
        else
          Coordinates.Add(C);
      except
        on E: ERangeError do
          Writeln('Error: ', E.Message);
      end;
    end;

    Writeln('Valid coordinates:');
    for C in Coordinates do
      Writeln('(', C.X, ', ', C.Y, ')');
  finally
    Coordinates.Free;
  end;
end.
