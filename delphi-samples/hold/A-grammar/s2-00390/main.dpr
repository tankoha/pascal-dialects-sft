program StringCounter;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TStringCount = record
    Str: string;
    Count: Integer;
  end;

var
  Counter: TDictionary<string, Integer>;
  Items: TList<TStringCount>;
  I: Integer;
begin
  Counter := TDictionary<string, Integer>.Create;
  try
    while not Eof do
    begin
      var S: string;
      ReadLn(S);
      if S <> '' then
      begin
        if not Counter.TryGetValue(S, I) then
          Counter.Add(S, 1)
        else
          Counter[S] := Counter[S] + 1;
      end;
    end;

    Items := TList<TStringCount>.Create;
    for var Pair in Counter do
    begin
      var Entry: TStringCount;
      Entry.Str := Pair.Key;
      Entry.Count := Pair.Value;
      Items.Add(Entry);
    end;

    Items.Sort(TComparer<TStringCount>.Construct(
      function(const A, B: TStringCount): Integer
      begin
        Result := CompareStr(A.Str, B.Str);
      end));

    for I := 0 to Items.Count - 1 do
      Writeln(Items[I].Str, ': ', Items[I].Count);
  finally
    Items.Free;
    Counter.Free;
  end;
end.
