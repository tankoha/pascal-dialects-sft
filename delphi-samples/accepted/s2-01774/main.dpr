program MatrixOperations;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMatrix = class
  private
    FData: array of array of Integer;
    FRows, FCols: Integer;
  public
    constructor Create(Rows, Cols: Integer);
    destructor Destroy; override;
    procedure Add(const Other: TMatrix); overload;
    procedure Add(const Other: TMatrix; out Result: TMatrix); overload;
    procedure Multiply(const Other: TMatrix; out Result: TMatrix);
  end;

  EMatrixError = class(Exception)
  end;

{ TMatrix }

constructor TMatrix.Create(Rows, Cols: Integer);
begin
  inherited Create;
  FRows := Rows;
  FCols := Cols;
  SetLength(FData, Rows, Cols);
end;

destructor TMatrix.Destroy;
var
  I: Integer;
begin
  for I := 0 to FRows - 1 do
    SetLength(FData[I], 0);
  inherited Destroy;
end;

procedure TMatrix.Add(const Other: TMatrix);
var
  I, J: Integer;
begin
  if (FRows <> Other.FRows) or (FCols <> Other.FCols) then
    raise EMatrixError.Create('Matrix dimensions do not match');
  for I := 0 to FRows - 1 do
    for J := 0 to FCols - 1 do
      FData[I, J] += Other.FData[I, J];
end;

procedure TMatrix.Add(const Other: TMatrix; out Result: TMatrix);
var
  I, J: Integer;
begin
  Result := TMatrix.Create(FRows, FCols);
  try
    for I := 0 to FRows - 1 do
      for J := 0 to FCols - 1 do
        Result.FData[I, J] := FData[I, J] + Other.FData[I, J];
  except
    Result.Free;
    raise;
  end;
end;

procedure TMatrix.Multiply(const Other: TMatrix; out Result: TMatrix);
var
  I, J, K: Integer;
  Sum: Integer;
begin
  if FCols <> Other.FRows then
    raise EMatrixError.Create('Matrix dimensions do not match');
  Result := TMatrix.Create(FRows, Other.FCols);
  try
    for I := 0 to FRows - 1 do
      for J := 0 to Other.FCols - 1 do
      begin
        Sum := 0;
        for K := 0 to FCols - 1 do
          Sum := Sum + FData[I, K] * Other.FData[K, J];
        Result.FData[I, J] := Sum;
      end;
  except
    Result.Free;
    raise;
  end;
end;

var
  A, B, C, D: TMatrix;
  I, J: Integer;
begin
  A := TMatrix.Create(2, 2);
  try
    B := TMatrix.Create(2, 2);
    try
      A.FData[0, 0] := 1; A.FData[0, 1] := 2;
      A.FData[1, 0] := 3; A.FData[1, 1] := 4;

      B.FData[0, 0] := 5; B.FData[0, 1] := 6;
      B.FData[1, 0] := 7; B.FData[1, 1] := 8;

      A.Add(B);
      for I := 0 to 1 do
        for J := 0 to 1 do
          WriteLn('A[', I, ',', J, '] = ', A.FData[I, J]);

      A.Add(B, C);
      try
        for I := 0 to 1 do
          for J := 0 to 1 do
            WriteLn('C[', I, ',', J, '] = ', C.FData[I, J]);
      finally
        C.Free;
      end;

      A.Multiply(B, D);
      try
        for I := 0 to 1 do
          for J := 0 to 1 do
            WriteLn('D[', I, ',', J, '] = ', D.FData[I, J]);
      finally
        D.Free;
      end;
    finally
      B.Free;
    end;
  finally
    A.Free;
  end;
end.
