program GenericStack;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  EStackEmpty = class(Exception);

  TStack<T> = class
  private
    FItems: TList<T>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Push(Item: T);
    function Pop: T;
    function Peek: T;
  end;

{ TStack<T> }

constructor TStack<T>.Create;
begin
  inherited;
  FItems := TList<T>.Create;
end;

destructor TStack<T>.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure TStack<T>.Push(Item: T);
begin
  FItems.Add(Item);
end;

function TStack<T>.Pop: T;
begin
  if FItems.Count = 0 then
    raise EStackEmpty.Create('Stack is empty');
  Result := FItems[FItems.Count - 1];
  FItems.Delete(FItems.Count - 1);
end;

function TStack<T>.Peek: T;
begin
  if FItems.Count = 0 then
    raise EStackEmpty.Create('Stack is empty');
  Result := FItems[FItems.Count - 1];
end;

var
  Stack: TStack<Integer>;
  Value: Integer;
begin
  Stack := TStack<Integer>.Create;
  try
    Stack.Push(10);
    Stack.Push(20);
    Stack.Push(30);

    WriteLn('Top: ', Stack.Peek);
    WriteLn('Popped: ', Stack.Pop);
    WriteLn('Popped: ', Stack.Pop);
    WriteLn('Popped: ', Stack.Pop);

    try
      Stack.Pop;
    except
      on E: EStackEmpty do
        WriteLn('Exception: ', E.Message);
    end;
  finally
    Stack.Free;
  end;
end.
