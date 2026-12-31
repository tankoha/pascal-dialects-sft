program SwapDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPoint = record
    X, Y: Integer;
  end;

  ESameObject = class(Exception);

  TBox<T> = class
  public
    class procedure Swap(A, B: TPoint);
  end;

{ TBox<T> }

class procedure TBox<T>.Swap(A, B: TPoint);
begin
  if @A = @B then
    raise ESameObject.Create('Cannot swap the same object');
  T.Swap(A, B);
end;

var
  P1, P2: TPoint;
begin
  P1.X := 1; P1.Y := 2;
  P2.X := 3; P2.Y := 4;

  Writeln('Before swap:');
  Writeln('P1: (', P1.X, ', ', P1.Y, ')');
  Writeln('P2: (', P2.X, ', ', P2.Y, ')');

  try
    TBox<TPoint>.Swap(P1, P2);
  except
    on E: ESameObject do
      Writeln('Exception: ', E.Message);
  end;

  Writeln('After swap:');
  Writeln('P1: (', P1.X, ', ', P1.Y, ')');
  Writeln('P2: (', P2.X, ', ', P2.Y, ')');
end.
