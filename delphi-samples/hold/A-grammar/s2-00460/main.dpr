program TestExtractPairs;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  Pairs: TList<TPair>;
  Pair: TPair;
begin
  Pairs := ExtractPairs('1A,2B,3C');
  try
    for Pair in Pairs do
      WriteLn(Pair.Number, ' ', Pair.Letter);
    WriteLn('Total pairs: ', Pairs.Count);
  finally
    Pairs.Free;
  end;
end.
