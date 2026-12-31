program GenericStackDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  EStackUnderflow = class(Exception)
  public
    constructor Create(const Msg: string);
  end;

  TStack<T> = class
  private
    FItems: TList<T>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Push(const Item: T);
    function Pop: T;
    function Peek: T;
    function IsEmpty: Boolean;
  end;

{ EStackUnderflow }

constructor EStackUnderflow.Create(const Msg: string);
begin
  inherited Create(Msg);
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
    raise EStackUnderflow.Create('Cannot pop from an empty stack');
  Result := FItems[FItems.Count - 1];
  FItems.Delete(FItems.Count - 1);
end;

function TStack<T>.Peek: T;
begin
  if IsEmpty then
    raise EStackUnderflow.Create('Cannot peek an empty stack');
  Result := FItems[FItems.Count - 1];
end;

function TStack<T>.IsEmpty: Boolean;
begin
  Result := FItems.Count = 0;
end;

var
  Stack: TStack<Integer>;
  Value: Integer;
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
      Value := Stack.Pop;
      Writeln(Value);
    end;

    try
      Value := Stack.Pop; // This should raise an exception
    except
      on E: EStackUnderflow do
        Writeln('Caught exception: ', E.Message);
    end;
  finally
    Stack.Free;
  end;
end.
