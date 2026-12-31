program MatrixProgram;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Matrix = class
  private
    FData: array of array of Integer;
  public
    constructor Create(Rows, Cols: Integer);
    destructor Destroy; override;
    function Add(const Other: Matrix): Matrix;
    procedure Print;
  end;

  DiagonalMatrix = class(Matrix)
  public
    constructor Create;
    function Add(const Other: Matrix): Matrix; override;
  end;

{ Matrix }

constructor Matrix.Create(Rows, Cols: Integer);
var
  i, j: Integer;
begin
  SetLength(FData, Rows, Cols);
  for i := 0 to Rows - 1 do
    for j := 0 to Cols - 1 do
      FData[i, j] := 0;
end;

destructor Matrix.Destroy;
begin
  inherited Destroy;
end;

function Matrix.Add(const Other: Matrix): Matrix;
var
  Result: Matrix;
  i, j: Integer;
begin
  Result := Matrix.Create(Length(FData), Length(FData[0]));
  for i := 0 to Length(FData) - 1 do
    for j := 0 to Length(FData[0]) - 1 do
      Result.FData[i, j] := FData[i, j] + Other.FData[i, j];
  Result := Result;
end;

procedure Matrix.Print;
var
  i, j: Integer;
begin
  for i := 0 to Length(FData) - 1 do
  begin
    for j := 0 to Length(FData[0]) - 1 do
      Write(FData[i, j]:4);
    Writeln;
  end;
end;

{ DiagonalMatrix }

constructor DiagonalMatrix.Create;
begin
  inherited Create(3, 3);
end;

function DiagonalMatrix.Add(const Other: Matrix): Matrix;
var
  Result: Matrix;
  i, j: Integer;
begin
  Result := Matrix.Create(3, 3);
  for i := 0 to 2 do
    for j := 0 to 2 do
      Result.FData[i, j] :=
        if i = j then FData[i, j] + Other.FData[i, j] else 0;
  Result := Result;
end;

var
  M1, M2, M3, M4: Matrix;
  DM1, DM2: DiagonalMatrix;
begin
  M1 := Matrix.Create(3, 3);
  try
    M1.FData[0, 0] := 1; M1.FData[0, 1] := 2; M1.FData[0, 2] := 3;
    M1.FData[1, 0] := 4; M1.FData[1, 1] := 5; M1.FData[1, 2] := 6;
    M1.FData[2, 0] := 7; M1.FData[2, 1] := 8; M1.FData[2, 2] := 9;

    M2 := Matrix.Create(3, 3);
    M2.FData[0, 0] := 9; M2.FData[0, 1] := 8; M2.FData[0, 2] := 7;
    M2.FData[1, 0] := 6; M2.FData[1, 1] := 5; M2.FData[1, 2] := 4;
    M2.FData[2, 0] := 3; M2.FData[2, 1] := 2; M2.FData[2, 2] := 1;

    Writeln('M1 + M2:');
    M3 := M1.Add(M2);
    M3.Print;

    DM1 := DiagonalMatrix.Create;
    DM1.FData[0, 0] := 1; DM1.FData[1, 1] := 2; DM1.FData[2, 2] := 3;

    DM2 := DiagonalMatrix.Create;
    DM2.FData[0, 0] := 4; DM2.FData[1, 1] := 5; DM2.FData[2, 2] := 6;

    Writeln('DiagonalMatrix + DiagonalMatrix:');
    M4 := DM1.Add(DM2);
    M4.Print;
  finally
    M1.Free;
    M2.Free;
    M3.Free;
    M4.Free;
    DM1.Free;
    DM2.Free;
  end;
end.
