program FruitCounts;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TFruitCount = record
    Name: string;
    Count: Integer;
  end;

var
  Fruits: TList<TFruitCount>;
  i: Integer;
  Fruit: TFruitCount;
begin
  Fruits := TList<TFruitCount>.Create;
  try
    Fruit.Name := 'Apple'; Fruit.Count := 5; Fruits.Add(Fruit);
    Fruit.Name := 'Banana'; Fruit.Count := 3; Fruits.Add(Fruit);
    Fruit.Name := 'Orange'; Fruit.Count := 7; Fruits.Add(Fruit);

    for i := 0 to Fruits.Count - 1 do
      WriteLn(Fruits[i].Name, ': ', Fruits[i].Count);
  finally
    Fruits.Free;
  end;
end.
