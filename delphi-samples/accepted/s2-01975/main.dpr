program MatrixOperations;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMatrix2x2 = record
    A, B, C, D: Integer;
  end;

var
  M1, M2: TMatrix2x2;
  det1, det2: Integer;
begin
  M1.A := 1; M1.B := 2; M1.C := 3; M1.D := 4;
  M2.A := 5; M2.B := 6; M2.C := 7; M2.D := 8;

  WriteLn('Matrix 1:');
  WriteLn(' ', M1.A, ' ', M1.B);
  WriteLn(' ', M1.C, ' ', M1.D);

  WriteLn('Matrix 2:');
  WriteLn(' ', M2.A, ' ', M2.B);
  WriteLn(' ', M2.C, ' ', M2.D);

  det1 := M1.A * M1.D - M1.B * M1.C;
  det2 := M2.A * M2.D - M2.B * M2.C;

  WriteLn('Determinant of Matrix 1: ', det1);
  WriteLn('Determinant of Matrix 2: ', det2);
end.
