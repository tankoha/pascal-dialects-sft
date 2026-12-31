program GenericRecordSwap;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPair<T> = record
    A, B: T;
  end;

function Swap(var P: TPair<Integer>): TPair<Integer>;
begin
  Result := P;
  P.B := Result.A;
  P.A := Result.B;
end;

var
  Pair: TPair<Integer>;
begin
  Pair.A := 10;
  Pair.B := 20;
  Swap(Pair);
  Writeln(Pair.A);
  Writeln(Pair.B);
end.
