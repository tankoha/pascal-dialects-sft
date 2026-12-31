program PrintMatrix;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math, System.Generics.Collections;

type
  Matrix = class
  private
    FData: array of array of Double;
    FRows: Integer;
    FCols: Integer;
  public
    constructor Create(Rows, Cols: Integer);
    property Rows: Integer read FRows;
    property Cols: Integer read FCols;
    property Data[I: Integer; J: Integer]: Double read FData[I][J] write FData[I][J];
  end;

constructor Matrix.Create(Rows, Cols: Integer);
begin
  FRows := Rows;
  FCols := Cols;
  SetLength(FData, Rows, Cols);
end;

var
  Mat: Matrix;
  I, J: Integer;
begin
  Mat := Matrix.Create(2, 3);
  try
    Mat.Data[0, 0] := 1.1; Mat.Data[0, 1] := 2.2; Mat.Data[0, 2] := 3.3;
    Mat.Data[1, 0] := 4.4; Mat.Data[1, 1] := 5.5; Mat.Data[1, 2] := 6.6;

    for I := 0 to Mat.Rows - 1 do
    begin
      for J := 0 to Mat.Cols - 1 do
        Write(Mat.Data[I, J]:0:1, ' ');
      Writeln;
    end;
  finally
    Mat.Free;
  end;
end.
