program SumOfSquares;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TNumber = record
    Value: Integer;
  end;

var
  Numbers: TList<TNumber>;
  N: TNumber;
  Sum: Integer;
begin
  Numbers := TList<TNumber>.Create;
  try
    N.Value := 1; Numbers.Add(N);
    N.Value := 2; Numbers.Add(N);
    N.Value := 3; Numbers.Add(N);

    Sum := 0;
    for var Num in Numbers do
      Sum := Sum + Num.Value * Num.Value;

    WriteLn(Sum);
  finally
    Numbers.Free;
  end;
end.
