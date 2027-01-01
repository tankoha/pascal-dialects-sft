program Median;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  TNumber = record
    Value: Integer;
  end;

var
  Numbers: TList<TNumber>;
  N: TNumber;
  Mid: Integer;
  Sum: Double;
begin
  Numbers := TList<TNumber>.Create;
  try
    N.Value := 1; Numbers.Add(N);
    N.Value := 2; Numbers.Add(N);
    N.Value := 3; Numbers.Add(N);
    N.Value := 4; Numbers.Add(N);
    N.Value := 5; Numbers.Add(N);

    Numbers.Sort(TComparer<TNumber>.Construct(
      function(const A, B: TNumber): Integer
      begin
        Result := A.Value - B.Value;
      end));

    Mid := Numbers.Count div 2;
    if Numbers.Count mod 2 = 1 then
      Writeln(Numbers[Mid].Value)
    else
    begin
      Sum := Numbers[Mid - 1].Value + Numbers[Mid].Value;
      Writeln(Sum / 2);
    end;
  finally
    Numbers.Free;
  end;
end.
