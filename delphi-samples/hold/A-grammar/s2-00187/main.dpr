program MatrixSum;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

type
  TMatrix = array[0..2, 0..2] of Integer;

var
  A, B, Sum: TMatrix;
  R, C: Integer;
  Count: Integer;
  S: string;
begin
  Count := 0;
  while Count < 9 do
  begin
    if not ReadLn(S) then Break;
    if Count < 9 then
    begin
      R := Count div 3;
      C := Count mod 3;
      A[R, C] := StrToInt(S);
      Inc(Count);
    end;
  end;

  Count := 0;
  while Count < 9 do
  begin
    if not ReadLn(S) then Break;
    if Count < 9 then
    begin
      R := Count div 3;
      C := Count mod 3;
      B[R, C] := StrToInt(S);
      Inc(Count);
    end;
  end;

  for var R := 0 to 2 do
    for var C := 0 to 2 do
      Sum[R, C] := A[R, C] + B[R, C];

  for var R := 0 to 2 do
  begin
    for var C := 0 to 2 do
      Write(Sum[R, C]:3);
    WriteLn;
  end;
end.
