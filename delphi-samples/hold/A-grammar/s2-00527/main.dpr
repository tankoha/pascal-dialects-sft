program ComplexNumbers;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Defaults;

type
  TComplex<T> = record
    Re, Im: T;
    function Add(const Other: TComplex<T>): TComplex<T>;
  end;

{ TComplex<T> }

function TComplex<T>.Add(const Other: TComplex<T>): TComplex<T>;
var
  Compare: IComparer<T>;
  ToDouble: reference to function(const V: T): Double;
begin
  Compare := TComparer<T>.Construct(
    function(const A, B: T): Integer
    begin
      Result := Integer(A) - Integer(B);
    end
  );
  ToDouble := function(const V: T): Double
    begin
      Result := Double(V);
    end;

  if Compare.Compare(Re, Other.Re) = 0 then
    Result.Re := Re
  else
    Result.Re := ToDouble(Re) + ToDouble(Other.Re);

  if Compare.Compare(Im, Other.Im) = 0 then
    Result.Im := Im
  else
    Result.Im := ToDouble(Im) + ToDouble(Other.Im);
end;

var
  C1, C2, Sum: TComplex<Integer>;
begin
  C1.Re := 3; C1.Im := 4;
  C2.Re := 1; C2.Im := 2;
  Sum := C1.Add(C2);
  WriteLn(Sum.Re, ' + ', Sum.Im, 'i');
end.
