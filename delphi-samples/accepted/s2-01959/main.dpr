program MatrixTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, MatrixUnit;

type
  TAnonymousMatrix = class(TInterfacedObject, IMatrix)
  public
    function Multiply(const A, B: TArray<TArray<Double>>): TArray<TArray<Double>>;
    procedure Print(const M: TArray<TArray<Double>>);
  end;

{ TAnonymousMatrix }

function TAnonymousMatrix.Multiply(const A, B: TArray<TArray<Double>>): TArray<TArray<Double>>;
var
  i, j, k: Integer;
  ResultMatrix: TArray<TArray<Double>>;
begin
  SetLength(ResultMatrix, Length(A));
  for i := 0 to High(A) do
  begin
    SetLength(ResultMatrix[i], Length(B[0]));
    for j := 0 to High(B[0]) do
    begin
      ResultMatrix[i][j] := 0;
      for k := 0 to High(A[0]) do
        ResultMatrix[i][j] += A[i][k] * B[k][j];
    end;
  end;
  Result := ResultMatrix;
end;

procedure TAnonymousMatrix.Print(const M: TArray<TArray<Double>>);
var
  i, j: Integer;
begin
  for i := 0 to High(M) do
  begin
    Write(M[i][0]:0:2);
    for j := 1 to High(M[0]) do
      Write(' ', M[i][j]:0:2);
    Writeln;
  end;
end;

var
  MatrixImpl: IMatrix;
  A, B, C: TArray<TArray<Double>>;
begin
  A := [[1.0, 2.0], [3.0, 4.0]];
  B := [[5.0, 6.0], [7.0, 8.0]];
  MatrixImpl := TAnonymousMatrix.Create;
  C := MatrixImpl.Multiply(A, B);
  MatrixImpl.Print(C);
end.
