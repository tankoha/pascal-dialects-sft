program SetOperations;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TSetOperations = class
  public
    class method Intersect(Set1, Set2: TList<Integer>): TList<Integer>;
  end;

class method TSetOperations.Intersect(Set1, Set2: TList<Integer>): TList<Integer>;
var
  ResultList: TList<Integer>;
  Item: Integer;
begin
  ResultList := TList<Integer>.Create;
  try
    for Item in Set1 do
      if Set2.Contains(Item) then
        ResultList.Add(Item);

    Result := ResultList;
  except
    ResultList.Free;
    raise;
  end;
end;

var
  Set1, Set2, Intersection: TList<Integer>;
begin
  Set1 := TList<Integer>.Create;
  Set2 := TList<Integer>.Create;

  try
    Set1.Add(1); Set1.Add(2); Set1.Add(3);
    Set2.Add(2); Set2.Add(3); Set2.Add(4);

    Intersection := TSetOperations.Intersect(Set1, Set2);

    for var Item in Intersection do
      Write(Item, ' ');
    Writeln;
  finally
    Set1.Free;
    Set2.Free;
    Intersection.Free;
  end;
end.
