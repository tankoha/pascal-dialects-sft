program MatrixOperations;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Matrix = class
  private
    FData: array of array of Integer;
    FRows, FCols: Integer;
  public
    constructor Create(Rows, Cols: Integer);
    destructor Destroy; override;
    procedure SetElement(Row, Col: Integer; Value: Integer);
    function GetElement(Row, Col: Integer): Integer;
    procedure Print;
    function Multiply(const Other: Matrix): Matrix;
  end;

{ Matrix }

constructor Matrix.Create(Rows, Cols: Integer);
begin
  FRows := Rows;
  FCols := Cols;
  SetLength(FData, FRows);
  for var I := 0 to FRows - 1 do
    SetLength(FData[I], FCols);
end;

destructor Matrix.Destroy;
begin
  for var I := 0 to FRows - 1 do
    SetLength(FData[I], 0);
  SetLength(FData, 0);
  inherited;
end;

procedure Matrix.SetElement(Row, Col: Integer; Value: Integer);
begin
  if (Row >= 0) and (Row < FRows) and (Col >= 0) and (Col < FCols) then
    FData[Row, Col] := Value;
end;

function Matrix.GetElement(Row, Col: Integer): Integer;
begin
  if (Row >= 0) and (Row < FRows) and (Col >= 0) and (Col < FCols) then
    Result := FData[Row, Col]
  else
    Result := 0;
end;

procedure Matrix.Print;
begin
  for var I := 0 to FRows - 1 do
  begin
    for var J := 0 to FCols - 1 do
      Write(FData[I, J]:4);
    Writeln;
  end;
end;

function Matrix.Multiply(const Other: Matrix): Matrix;
var
  ResultMatrix: Matrix;
  Sum: Integer;
begin
  if FCols <> Other.FRows then
  begin
    Result := nil;
    Exit;
  end;

  ResultMatrix := Matrix.Create(FRows, Other.FCols);
  try
    for var I := 0 to FRows - 1 do
      for var J := 0 to Other.FCols - 1 do
      begin
        Sum := 0;
        for var K := 0 to FCols - 1 do
          Sum := Sum + FData[I, K] * Other.FData[K, J];
        ResultMatrix.SetElement(I, J, Sum);
      end;
    Result := ResultMatrix;
  except
    ResultMatrix.Free;
    raise;
  end;
end;

var
  M1, M2, ResultMatrix: Matrix;
begin
  M1 := Matrix.Create(2, 3);
  try
    M1.SetElement(0, 0, 1);
    M1.SetElement(0, 1, 2);
    M1.SetElement(0, 2, 3);
    M1.SetElement(1, 0, 4);
    M1.SetElement(1, 1, 5);
    M1.SetElement(1, 2, 6);

    M2 := Matrix.Create(3, 2);
    try
      M2.SetElement(0, 0, 7);
      M2.SetElement(0, 1, 8);
      M2.SetElement(1, 0, 9);
      M2.SetElement(1, 1, 10);
      M2.SetElement(2, 0, 11);
      M2.SetElement(2, 1, 12);

      ResultMatrix := M1.Multiply(M2);
      try
        Writeln('Matrix 1:');
        M1.Print;
        Writeln('Matrix 2:');
        M2.Print;
        Writeln('Result of multiplication:');
        if Assigned(ResultMatrix) then
          ResultMatrix.Print
        else
          Writeln('Matrices cannot be multiplied (incompatible dimensions)');
      finally
        ResultMatrix.Free;
      end;
    finally
      M2.Free;
    end;
  finally
    M1.Free;
  end;
end.
