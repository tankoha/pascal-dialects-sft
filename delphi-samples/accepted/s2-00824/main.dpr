program MatrixMultiplication;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  Matrix = class
  private
    FRows, FCols: Integer;
    FData: array of array of Integer;
  public
    constructor Create(Rows, Cols: Integer);
    procedure Multiply(Scalar: Integer);
    function ToString: string;
  end;

{ Matrix }

constructor Matrix.Create(Rows, Cols: Integer);
begin
  FRows := Rows;
  FCols := Cols;
  SetLength(FData, Rows);
  for var R := 0 to Rows - 1 do
    SetLength(FData[R], Cols);
end;

procedure Matrix.Multiply(Scalar: Integer);
var
  R, C: Integer;
begin
  for R := 0 to FRows - 1 do
    for C := 0 to FCols - 1 do
      FData[R][C] := FData[R][C] * Scalar;
end;

function Matrix.ToString: string;
var
  R, C: Integer;
  Str: string;
begin
  Str := '';
  for R := 0 to FRows - 1 do
  begin
    for C := 0 to FCols - 1 do
    begin
      if C > 0 then
        Str := Str + ' ';
      Str := Str + IntToStr(FData[R][C]);
    end;
    Str := Str + sLineBreak;
  end;
  Result := Str;
end;

var
  M: Matrix;
begin
  M := Matrix.Create(3, 3);
  try
    M.FData[0][0] := 1; M.FData[0][1] := 2; M.FData[0][2] := 3;
    M.FData[1][0] := 4; M.FData[1][1] := 5; M.FData[1][2] := 6;
    M.FData[2][0] := 7; M.FData[2][1] := 8; M.FData[2][2] := 9;

    M.Multiply(2);

    Write(M.ToString);
  finally
    M.Free;
  end;
end.
