program GCDLCMCalculator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TResult = record
    GCD: Integer;
    LCM: Integer;
  end;

var
  numbers: TList<Integer>;
  results: TList<TResult>;
  N: Integer;
  Code: Integer;
  R: TResult;
begin
  numbers := TList<Integer>.Create;
  results := TList<TResult>.Create;
  try
    while True do
    begin
      {$I-}
      ReadLn(N);
      {$I+}
      Code := IOResult;
      if Code <> 0 then
      begin
        Writeln('Error: Invalid input encountered.');
        Break;
      end;
      numbers.Add(N);
      R.GCD := GCD(N, 12);
      R.LCM := LCM(N, 12);
      results.Add(R);
    end;

    for var i := 0 to results.Count - 1 do
      Writeln('Number: ', numbers[i], ' GCD: ', results[i].GCD, ' LCM: ', results[i].LCM);
  finally
    numbers.Free;
    results.Free;
  end;
end.
