program FloatingSum;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math, System.Generics.Collections;

type
  TDoublePredicate = reference to function(const V: Double): Boolean;

  SeriesHelper = class
  public
    class function SumFiltered(const Numbers: TList<Double>; const Predicate: TDoublePredicate): Double;
  end;

class function SeriesHelper.SumFiltered(const Numbers: TList<Double>; const Predicate: TDoublePredicate): Double;
var
  Total: Double;
  i: Integer;
begin
  Total := 0.0;
  for i := 0 to Numbers.Count - 1 do
    if Predicate(Numbers[i]) then
      Total := Total + Numbers[i];
  Result := Total;
end;

var
  Numbers: TList<Double>;
begin
  Numbers := TList<Double>.Create;
  try
    Numbers.Add(1.23);
    Numbers.Add(4.56);
    Numbers.Add(7.89);
    Numbers.Add(10.11);
    Numbers.Add(13.14);

    Writeln(Format('%.2f', [SeriesHelper.SumFiltered(Numbers,
      function(const V: Double): Boolean
      begin
        Result := V > 5.0;
      end)]));
  finally
    Numbers.Free;
  end;
end.
