unit GenericProcessor;

interface

uses
  System.Generics.Collections;

type
  TFunc<T, Boolean> = reference to function(const V: T): Boolean;

  IProcessor<T> = interface
    function Process(const Items: TList<T>; Condition: TFunc<T, Boolean>): Integer;
  end;

  TProcessor<T> = class(TInterfacedObject, IProcessor<T>)
  public
    function Process(const Items: TList<T>; Condition: TFunc<T, Boolean>): Integer;
  end;

implementation

function TProcessor<T>.Process(const Items: TList<T>; Condition: TFunc<T, Boolean>): Integer;
var
  Count: Integer;
  Item: T;
begin
  Count := 0;
  for Item in Items do
    if Condition(Item) then
      Inc(Count);
  Result := Count;
end;

end.
