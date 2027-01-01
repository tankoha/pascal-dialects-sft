program TestNumberPairs;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, NumberPairs;

var
  IntPair1, IntPair2: TNumberPair<Integer>;
  StrPair: TNumberPair<string>;
begin
  IntPair1.A := 1; IntPair1.B := 2;
  IntPair2.A := 3; IntPair2.B := 4;
  StrPair.A := 'Hello'; StrPair.B := 'World';

  IntPair1.Swap;
  IntPair2.Swap;
  StrPair.Swap;

  WriteLn('IntPair1: ', IntPair1.A, ', ', IntPair1.B);
  WriteLn('IntPair2: ', IntPair2.A, ', ', IntPair2.B);
  WriteLn('StrPair: ', StrPair.A, ', ', StrPair.B);
end.
