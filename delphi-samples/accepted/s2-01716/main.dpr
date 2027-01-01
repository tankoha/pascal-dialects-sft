program GenericCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  TCalculator = class
    class function Max<T>(A, B: T): T;
    class function Sum(Values: TList<Integer>): Integer;
  end;

{ TCalculator }

class function TCalculator.Max<T>(A, B: T): T;
begin
  if TComparer<T>.Default.Compare(A, B) > 0 then
    Result := A
  else
    Result := B;
end;

class function TCalculator.Sum(Values: TList<Integer>): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I in Values do
    Result := Result + I;
end;

var
  Calc: TCalculator;
  Numbers: TList<Integer>;
begin
  Calc := TCalculator.Create;
  Numbers := TList<Integer>.Create;
  try
    Writeln('Max of 5 and 10: ', Calc.Max<Integer>(5, 10));
    Numbers.Add(1);
    Numbers.Add(2);
    Numbers.Add(3);
    Writeln('Sum of [1, 2, 3]: ', Calc.Sum(Numbers));
  finally
    Calc.Free;
    Numbers.Free;
  end;
end.
