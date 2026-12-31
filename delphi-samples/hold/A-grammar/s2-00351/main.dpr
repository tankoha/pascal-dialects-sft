program MatrixTransformation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TMatrix<T> = class(TInterfacedObject)
  private
    FData: array of array of T;
    FRows, FCols: Integer;
  public
    constructor Create(Rows, Cols: Integer);
    function Add(const Other: TMatrix<T>): TMatrix<T>;
    function Multiply(Scalar: T): TMatrix<T>;
    function Transform(Proc: TProc<T>): TMatrix<T>;
    property Data[Row, Col: Integer]: T read FData[Row, Col] write FData[Row, Col];
  end;

  IMatrix<T> = interface
    function Add(const Other: TMatrix<T>): TMatrix<T>;
    function Multiply(Scalar: T): TMatrix<T>;
  end;

  TProc<T> = reference to procedure(var Value: T);

{ TMatrix<T> }

constructor TMatrix<T>.Create(Rows, Cols: Integer);
begin
  FRows := Rows;
  FCols := Cols;
  SetLength(FData, Rows, Cols);
end;

function TMatrix<T>.Add(const Other: TMatrix<T>): TMatrix<T>;
var
  Result: TMatrix<T>;
  R, C: Integer;
begin
  if (FRows <> Other.FRows) or (FCols <> Other.FCols) then
    raise Exception.Create('Matrices must have the same dimensions');
  Result := TMatrix<T>.Create(FRows, FCols);
  for R := 0 to FRows - 1 do
    for C := 0 to FCols - 1 do
      Result.Data[R, C] := FData[R, C] + Other.Data[R, C];
  Result := Result;
end;

function TMatrix<T>.Multiply(Scalar: T): TMatrix<T>;
var
  Result: TMatrix<T>;
  R, C: Integer;
begin
  Result := TMatrix<T>.Create(FRows, FCols);
  for R := 0 to FRows - 1 do
    for C := 0 to FCols - 1 do
      Result.Data[R, C] := FData[R, C] * Scalar;
  Result := Result;
end;

function TMatrix<T>.Transform(Proc: TProc<T>): TMatrix<T>;
var
  R, C: Integer;
begin
  for R := 0 to FRows - 1 do
    for C := 0 to FCols - 1 do
      Proc(FData[R, C]);
  Result := Self;
end;

procedure PrintMatrix(const M: TMatrix<Integer>);
var
  R, C: Integer;
begin
  for R := 0 to M.FRows - 1 do
  begin
    for C := 0 to M.FCols - 1 do
      Write(Format('%3d', [M.Data[R, C]]));
    Writeln;
  end;
end;

var
  Matrix: TMatrix<Integer>;
  R, C: Integer;
begin
  Matrix := TMatrix<Integer>.Create(2, 3);
  Matrix.Data[0, 0] := 1;
  Matrix.Data[0, 1] := 2;
  Matrix.Data[0, 2] := 3;
  Matrix.Data[1, 0] := 4;
  Matrix.Data[1, 1] := 5;
  Matrix.Data[1, 2] := 6;

  Matrix.Transform(
    procedure(var Value: Integer)
    begin
      if Odd(Value) then
        Value := -Value;
    end);

  PrintMatrix(Matrix);
end.
