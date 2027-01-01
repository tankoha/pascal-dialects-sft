program StackTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TStack<T> = class
  private
    FItems: TList<T>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Push(const Item: T);
    function Pop: T;
    function IsEmpty: Boolean;
  end;

{ TStack<T> }

constructor TStack<T>.Create;
begin
  FItems := TList<T>.Create;
end;

destructor TStack<T>.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure TStack<T>.Push(const Item: T);
begin
  FItems.Add(Item);
end;

function TStack<T>.Pop: T;
begin
  if IsEmpty then
    raise Exception.Create('Stack is empty');
  Result := FItems[FItems.Count - 1];
  FItems.Delete(FItems.Count - 1);
end;

function TStack<T>.IsEmpty: Boolean;
begin
  Result := FItems.Count = 0;
end;

var
  Stack: TStack<Integer>;
  Item: Integer;
begin
  Stack := TStack<Integer>.Create;
  try
    Stack.Push(1);
    Stack.Push(2);
    Stack.Push(3);
    Stack.Push(4);
    Stack.Push(5);

    while not Stack.IsEmpty do
    begin
      Item := Stack.Pop;
      Writeln(Item);
    end;
  finally
    Stack.Free;
  end;
end.
