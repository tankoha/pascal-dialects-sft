program TestStats;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Defaults, Stats;

var
  Values: TArray<Double>;
  Kinds: TStatKinds;
  Comparer: IComparer<Double>;
begin
  Values := [1.5, 4.0, 2.5, 4.0];
  Kinds := [skMin, skMean];

  Comparer := TComparer<Double>.Construct(
    function(const A, B: Double): Integer
    begin
      if A < B then Result := -1
      else if A > B then Result := 1
      else Result := 0;
    end
  );

  for var K in Kinds do
  begin
    case K of
      skMin: Write('Min: ');
      skMax: Write('Max: ');
      skMean: Write('Mean: ');
    end;
    WriteLn(TStats.Compute(Values, K):0:2);
  end;

  Write('Fours: ');
  WriteLn(TStats.CountEqual<Double>(Values, 4.0, Comparer));
end.
