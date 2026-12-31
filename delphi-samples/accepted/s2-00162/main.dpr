program StackDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TStack = record
  private
    FItems: TList<Integer>;
  public
    procedure Push(Value: Integer);
    function Pop: Integer;
    function Peek: Integer;
    function IsEmpty: Boolean;
    procedure PrintAll;
  end;

procedure TStack.Push(Value: Integer);
begin
  if FItems = nil then
    FItems := TList<Integer>.Create;
  FItems.Add(Value);
end;

function TStack.Pop: Integer;
begin
  if IsEmpty then
    raise Exception.Create('Stack is empty');
  Result := FItems[FItems.Count - 1];
  FItems.Delete(FItems.Count - 1);
end;

function TStack.Peek: Integer;
begin
  if IsEmpty then
    raise Exception.Create('Stack is empty');
  Result := FItems[FItems.Count - 1];
end;

function TStack.IsEmpty: Boolean;
begin
  Result := (FItems = nil) or (FItems.Count = 0);
end;

procedure TStack.PrintAll;
var
  I: Integer;
begin
  for I := FItems.Count - 1 downto 0 do
    Writeln(FItems[I]);
end;

var
  Stack: TStack;
begin
  try
    Stack.Push(10);
    Stack.Push(20);
    Stack.Push(30);

    Writeln('Top element: ', Stack.Peek);
    Writeln('Popped element: ', Stack.Pop);

    Writeln('Remaining elements:');
    Stack.PrintAll;
  finally
    if Stack.FItems <> nil then
      Stack.FItems.Free;
  end;
end.
