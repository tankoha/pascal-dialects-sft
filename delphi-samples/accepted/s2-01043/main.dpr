program GenericPairSwap;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPair<T> = record
    A, B: T;
    procedure Swap;
  end;

procedure TPair<T>.Swap;
var
  Temp: T;
begin
  Temp := A;
  A := B;
  B := Temp;
end;

var
  Pair1, Pair2, Pair3: TPair<Integer>;
begin
  Pair1.A := 10; Pair1.B := 20; Pair1.Swap; Writeln('Pair1: ', Pair1.A, ', ', Pair1.B);
  Pair2.A := 30; Pair2.B := 40; Pair2.Swap; Writeln('Pair2: ', Pair2.A, ', ', Pair2.B);
  Pair3.A := 50; Pair3.B := 60; Pair3.Swap; Writeln('Pair3: ', Pair3.A, ', ', Pair3.B);
end.
