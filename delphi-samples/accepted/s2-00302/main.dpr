program MatrixSum;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Matrix = class
  public
    Data: array of array of Integer;
    procedure Print; virtual;
  end;

  AdditionMatrix = class(Matrix)
  public
    procedure Print; override;
  end;

{ Matrix }

procedure Matrix.Print;
begin
  for var I := 0 to Length(Data) - 1 do
  begin
    for var J := 0 to Length(Data[I]) - 1 do
      Write(Data[I, J]:4);
    Writeln;
  end;
end;

{ AdditionMatrix }

procedure AdditionMatrix.Print;
var
  Sum: Integer;
begin
  Sum := 0;
  for var I := 0 to Length(Data) - 1 do
    for var J := 0 to Length(Data[I]) - 1 do
      Sum := Sum + Data[I, J];
  Writeln('Sum of all elements: ', Sum);
end;

var
  Mat: AdditionMatrix;
begin
  Mat := AdditionMatrix.Create;
  try
    SetLength(Mat.Data, 2, 3);
    Mat.Data[0, 0] := 1; Mat.Data[0, 1] := 2; Mat.Data[0, 2] := 3;
    Mat.Data[1, 0] := 4; Mat.Data[1, 1] := 5; Mat.Data[1, 2] := 6;
    Mat.Print;
  finally
    Mat.Free;
  end;
end.
