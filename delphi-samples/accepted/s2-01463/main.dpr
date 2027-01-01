program ComplexNumbers;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TComplex<T> = record
    Real, Imag: T;
  end;

  TUtils = class
  public
    class function AddComplex<T>(A, B: TComplex<T>): TComplex<T>; static;
  end;

class function TUtils.AddComplex<T>(A, B: TComplex<T>): TComplex<T>;
begin
  Result.Real := A.Real + B.Real;
  Result.Imag := A.Imag + B.Imag;
end;

var
  C1, C2, Sum: TComplex<Double>;
begin
  C1.Real := 3; C1.Imag := 4;
  C2.Real := 1; C2.Imag := 2;
  Sum := TUtils.AddComplex<Double>(C1, C2);
  WriteLn(Format('%.0f + %.0fi', [Sum.Real, Sum.Imag]));
end.
