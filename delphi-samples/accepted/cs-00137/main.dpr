program GenericPointDistance;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TPoint<T> = record
  private
    Fx, Fy: T;
  public
    constructor Create(X, Y: T);
    class function DistanceTo(const Self: TPoint<T>; const Other: TPoint<T>): Double; static;
    property X: T read Fx write Fx;
    property Y: T read Fy write Fy;
  end;

{ TPoint<T> }

constructor TPoint<T>.Create(X, Y: T);
begin
  Fx := X;
  Fy := Y;
end;

class function TPoint<T>.DistanceTo(const Self: TPoint<T>; const Other: TPoint<T>): Double; static;
begin
  Result := Sqrt(Sqr(Self.Fx - Other.Fx) + Sqr(Self.Fy - Other.Fy));
end;

var
  P1, P2: TPoint<Double>;
begin
  P1 := TPoint<Double>.Create(1.0, 2.0);
  P2 := TPoint<Double>.Create(4.0, 6.0);

  try
    Writeln('Distance: ', TPoint<Double>.DistanceTo(P1, P2):0:2);
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
