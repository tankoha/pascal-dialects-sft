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
    function GetData(I, J: Integer): Double;
    procedure SetData(I, J: Integer; Value: Double);
  end;

constructor Matrix.Create(Rows, Cols: Integer);
begin
  FRows := Rows;
  FCols := Cols;
  SetLength(FData, Rows, Cols);
end;

function Matrix.GetData(I, J: Integer): Double;
begin
  Result := FData[I, J];
end;

procedure Matrix.SetData(I, J: Integer; Value: Double);
begin
  FData[I, J] := Value;
end;

var
  Mat: Matrix;
  I, J: Integer;
begin
  Mat := Matrix.Create(2, 3);
  try
    Mat.SetData(0, 0, 1.1); Mat.SetData(0, 1, 2.2); Mat.SetData(0, 2, 3.3);
    Mat.SetData(1, 0, 4.4); Mat.SetData(1, 1, 5.5); Mat.SetData(1, 2, 6.6);

    for I := 0 to Mat.Rows - 1 do
    begin
      for J := 0 to Mat.Cols - 1 do
      begin
        if J > 0 then
          Write(' ');
        Write(Mat.GetData(I, J):0:1);
      end;
      Writeln;
    end;
  finally
    Mat.Free;
  end;
end.
