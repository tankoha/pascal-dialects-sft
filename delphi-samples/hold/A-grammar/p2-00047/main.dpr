program MatrixTranspose;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TMatrix = array of array of Integer;
  Matrix2x3 = record
  private
    FData: TMatrix;
  public
    constructor Create(const Data: TMatrix);
    function Transpose: Matrix3x2;
    procedure Print;
  end;

  Matrix3x2 = record
  private
    FData: TMatrix;
  public
    constructor Create(const Data: TMatrix);
    procedure Print;
  end;

constructor Matrix2x3.Create(const Data: TMatrix);
var
  R, C: Integer;
begin
  SetLength(FData, 2, 3);
  for R := 0 to 1 do
    for C := 0 to 2 do
      FData[R, C] := Data[R, C];
end;

function Matrix2x3.Transpose: Matrix3x2;
var
  R, C: Integer;
begin
  Result := Matrix3x2.Create(nil);
  SetLength(Result.FData, 3, 2);
  for R := 0 to 1 do
    for C := 0 to 2 do
      Result.FData[C, R] := FData[R, C];
end;

procedure Matrix2x3.Print;
var
  R, C: Integer;
begin
  for R := 0 to 1 do
  begin
    for C := 0 to 2 do
      Write(FData[R, C]:4);
    Writeln;
  end;
end;

constructor Matrix3x2.Create(const Data: TMatrix);
var
  R, C: Integer;
begin
  SetLength(FData, 3, 2);
  if Assigned(Data) then
    for R := 0 to 2 do
      for C := 0 to 1 do
        FData[R, C] := Data[R, C];
end;

procedure Matrix3x2.Print;
var
  R, C: Integer;
begin
  for R := 0 to 2 do
  begin
    for C := 0 to 1 do
      Write(FData[R, C]:4);
    Writeln;
  end;
end;

var
  M: Matrix2x3;
  T: Matrix3x2;
  Data: TMatrix;
begin
  SetLength(Data, 2, 3);
  Data[0, 0] := 1; Data[0, 1] := 2; Data[0, 2] := 3;
  Data[1, 0] := 4; Data[1, 1] := 5; Data[1, 2] := 6;

  M := Matrix2x3.Create(Data);
  M.Print;
  Writeln;

  T := M.Transpose;
  T.Print;
end.
