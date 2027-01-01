program StackTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TStack<T> = record
    Items: TList<T>;
    procedure Push(Item: T);
    function Pop: T;
    function Count: Integer;
  end;

procedure TStack<T>.Push(Item: T);
begin
  Items.Add(Item);
end;

function TStack<T>.Pop: T;
begin
  Result := Items[Items.Count - 1];
  Items.Delete(Items.Count - 1);
end;

function TStack<T>.Count: Integer;
begin
  Result := Items.Count;
end;

var
  Stack: TStack<Integer>;
  I: Integer;
begin
  Stack.Items := TList<Integer>.Create;
  try
    Stack.Push(1);
    Stack.Push(2);
    Stack.Push(3);
    Writeln(Stack.Pop); // 3
    Writeln(Stack.Pop); // 2
    Writeln(Stack.Pop); // 1
  finally
    Stack.Items.Free;
  end;
end.
