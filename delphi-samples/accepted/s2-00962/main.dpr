program MatrixOperations;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Matrix = class
  private
    Data: array[0..1, 0..1] of Integer;
  public
    constructor Create(const A, B, C, D: Integer);
    function Add(const Other: Matrix): Matrix;
    function Multiply(const Scalar: Integer): Matrix;
    procedure Print;
  end;

{ Matrix }

constructor Matrix.Create(const A, B, C, D: Integer);
begin
  Data[0, 0] := A;
  Data[0, 1] := B;
  Data[1, 0] := C;
  Data[1, 1] := D;
end;

function Matrix.Add(const Other: Matrix): Matrix;
begin
  Result := Matrix.Create(
    Data[0, 0] + Other.Data[0, 0],
    Data[0, 1] + Other.Data[0, 1],
    Data[1, 0] + Other.Data[1, 0],
    Data[1, 1] + Other.Data[1, 1]
  );
end;

function Matrix.Multiply(const Scalar: Integer): Matrix;
begin
  Result := Matrix.Create(
    Data[0, 0] * Scalar,
    Data[0, 1] * Scalar,
    Data[1, 0] * Scalar,
    Data[1, 1] * Scalar
  );
end;

procedure Matrix.Print;
var
  I, J: Integer;
begin
  for I := 0 to 1 do
  begin
    for J := 0 to 1 do
      Write(Data[I, J]:5);
    Writeln;
  end;
end;

var
  M1, M2, M3, M4: Matrix;
begin
  M1 := Matrix.Create(1, 2, 3, 4);
  try
    M2 := Matrix.Create(5, 6, 7, 8);
    try
      M3 := M1.Add(M2);
      try
        M3.Print;
        M4 := M3.Multiply(2);
        try
          M4.Print;
        finally
          M4.Free;
        end;
      finally
        M3.Free;
      end;
    finally
      M2.Free;
    end;
  finally
    M1.Free;
  end;
end.
