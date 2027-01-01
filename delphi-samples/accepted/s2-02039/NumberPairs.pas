unit NumberPairs;

interface

type
  TNumberPair<T> = record
    A, B: T;
    procedure Swap;
  end;

implementation

procedure TNumberPair<T>.Swap;
var
  Temp: T;
begin
  Temp := A;
  A := B;
  B := Temp;
end;

end.
