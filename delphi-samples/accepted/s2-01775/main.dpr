program StackDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TStack<T> = record
    Items: array of T;
    Count: Integer;
    procedure Push(Item: T);
    function Pop: T;
  end;

procedure TStack<T>.Push(Item: T);
begin
  if Count = Length(Items) then
    SetLength(Items, Count * 2 + 1);
  Items[Count] := Item;
  Inc(Count);
end;

function TStack<T>.Pop: T;
begin
  if Count = 0 then
    raise Exception.Create('Stack is empty');
  Dec(Count);
  Result := Items[Count];
end;

var
  Numbers: array[1..5] of Integer;
  Stack: TStack<Integer>;
  i: Integer;
begin
  Numbers[1] := 10;
  Numbers[2] := 20;
  Numbers[3] := 30;
  Numbers[4] := 40;
  Numbers[5] := 50;

  for i := 1 to 5 do
    Writeln(Numbers[i]);

  Stack.Items := nil;
  Stack.Count := 0;
  for i := 1 to 5 do
    Stack.Push(Numbers[i]);

  for i := 1 to 5 do
    Writeln(Stack.Pop);
end.
