program MatrixDeterminant;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMatrix2x2 = record
    A, B, C, D: Integer;
    procedure Print;
    function Determinant: Integer;
  end;

procedure TMatrix2x2.Print;
begin
  WriteLn('Matrix:');
  WriteLn(' ', A, ' ', B);
  WriteLn(' ', C, ' ', D);
end;

function TMatrix2x2.Determinant: Integer;
begin
  Result := A * D - B * C;
end;

var
  M1, M2: TMatrix2x2;
begin
  M1.A := 1; M1.B := 2; M1.C := 3; M1.D := 4;
  M2.A := 5; M2.B := 6; M2.C := 7; M2.D := 8;

  M1.Print;
  WriteLn('Determinant: ', M1.Determinant);
  M2.Print;
  WriteLn('Determinant: ', M2.Determinant);
end.
