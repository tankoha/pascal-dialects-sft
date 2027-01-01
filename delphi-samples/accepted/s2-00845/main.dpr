program GenericListCount;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  EmptyListException = class(Exception)
  end;

  TPredicate<T> = reference to function(const Value: T): Boolean;

  ListUtils<T> = class
  public
    class function CountIf(const List: TList<T>; const Predicate: TPredicate<T>): Integer;
  end;

{ ListUtils<T> }

class function ListUtils<T>.CountIf(const List: TList<T>; const Predicate: TPredicate<T>): Integer;
var
  Count: Integer;
  Item: T;
begin
  if List.Count = 0 then
    raise EmptyListException.Create('List is empty');

  Count := 0;
  for var i := 0 to List.Count - 1 do
  begin
    Item := List[i];
    if Predicate(Item) then
      Inc(Count);
  end;
  Result := Count;
end;

var
  Numbers: TList<Integer>;
  EvenCount: Integer;
begin
  Numbers := TList<Integer>.Create;
  try
    Numbers.Add(1);
    Numbers.Add(2);
    Numbers.Add(3);
    Numbers.Add(4);

    try
      EvenCount := ListUtils<Integer>.CountIf(Numbers, function(const V: Integer): Boolean
        begin
          Result := (V mod 2) = 0;
        end);
      Writeln('Even numbers count: ', EvenCount);
    except
      on E: EmptyListException do
        Writeln('Error: ', E.Message);
    end;
  finally
    Numbers.Free;
  end;
end.
