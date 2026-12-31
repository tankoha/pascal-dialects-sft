program MatrixMultiplication;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  IMatrix = interface
    function Multiply(const Other: IMatrix): IMatrix;
  end;

  TMatrix2x2 = class(TInterfacedObject, IMatrix)
  private
    FData: array[0..1, 0..1] of Double;
  public
    constructor Create(a, b, c, d: Double);
    function Multiply(const Other: IMatrix): IMatrix;
  end;

var
  A, B, C: IMatrix;
  AreEqual: Boolean;
begin
  A := TMatrix2x2.Create(1, 2, 3, 4);
  B := TMatrix2x2.Create(5, 6, 7, 8);
  C := A.Multiply(B);

  with TMatrix2x2(C).FData do
    Writeln('[' + FloatToStr(Data[0, 0]) + ' ' + FloatToStr(Data[0, 1]) + '; ' +
            FloatToStr(Data[1, 0]) + ' ' + FloatToStr(Data[1, 1]) + ']');

  AreEqual := (TMatrix2x2(A).FData = TMatrix2x2(B).FData) and
               (TMatrix2x2(A).FData = TMatrix2x2(C).FData);

  Writeln('AreEqual: ', AreEqual);
end.

{ TMatrix2x2 }

constructor TMatrix2x2.Create(a, b, c, d: Double);
begin
  FData[0, 0] := a;
  FData[0, 1] := b;
  FData[1, 0] := c;
  FData[1, 1] := d;
end;

function TMatrix2x2.Multiply(const Other: IMatrix): IMatrix;
var
  OtherMatrix: TMatrix2x2;
  ResultMatrix: TMatrix2x2;
  i, j, k: Integer;
begin
  OtherMatrix := TMatrix2x2(Other);
  ResultMatrix := TMatrix2x2.Create(0, 0, 0, 0);
  for i := 0 to 1 do
  begin
    for j := 0 to 1 do
    begin
      for k := 0 to 1 do
        ResultMatrix.FData[i, j] := ResultMatrix.FData[i, j] + FData[i, k] * OtherMatrix.FData[k, j];
    end;
  end;
  Result := ResultMatrix;
end;
