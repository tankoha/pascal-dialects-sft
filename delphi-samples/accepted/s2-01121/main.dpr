program FloatingMean;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Math;

type
  EEmptyListException = class(Exception);

  TStats<T> = class
  public
    class function CalculateMean(Values: TList<T>): Double;
  end;

{ TStats<T> }

class function TStats<T>.CalculateMean(Values: TList<T>): Double;
begin
  if Values.Count = 0 then
    raise EEmptyListException.Create('The list is empty');
  Result := 0;
  for var i := 0 to Values.Count - 1 do
    Result := Result + T(Values[i]);
  Result := Result / Values.Count;
end;

var
  Numbers: TList<Double>;
begin
  Numbers := TList<Double>.Create;
  try
    Numbers.Add(3.14);
    Numbers.Add(2.71);
    Numbers.Add(1.41);
    try
      Writeln(Format('Mean: %.2f', [TStats<Double>.CalculateMean(Numbers)]));
    except
      on E: EEmptyListException do
        Writeln(E.Message);
    end;
  finally
    Numbers.Free;
  end;
end.
