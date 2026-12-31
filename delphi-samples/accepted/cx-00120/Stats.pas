unit Stats;

interface

uses
  System.SysUtils, System.Generics.Defaults;

type
  TStatKind = (skMin, skMax, skMean);
  TStatKinds = set of TStatKind;

  TStats = class
  public
    class function Compute(const Values: TArray<Double>; Kind: TStatKind): Double;
    class function CountEqual<T>(const Values: TArray<T>; Value: T; Compare: IComparer<T>): Integer;
  end;

implementation

class function TStats.Compute(const Values: TArray<Double>; Kind: TStatKind): Double;
begin
  case Kind of
    skMin: Result := Values[0];
    skMax: Result := Values[0];
    skMean: Result := 0;
  end;

  for var V in Values do
  begin
    case Kind of
      skMin: if V < Result then Result := V;
      skMax: if V > Result then Result := V;
      skMean: Result := Result + V;
    end;
  end;

  if Kind = skMean then
    Result := Result / Length(Values);
end;

class function TStats.CountEqual<T>(const Values: TArray<T>; Value: T; Compare: IComparer<T>): Integer;
begin
  Result := 0;
  for var V in Values do
    if Compare.Compare(V, Value) = 0 then
      Inc(Result);
end;

end.
