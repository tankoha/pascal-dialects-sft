program GenericStackDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  EStackEmpty = class(Exception)
  end;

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
    raise EStackEmpty.Create('Stack is empty');
  Result := FItems[FItems.Count - 1];
  FItems.Delete(FItems.Count - 1);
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
    Stack.Push(10);
    Stack.Push(20);
    Stack.Push(30);

    try
      Value := Stack.Pop;
      Writeln('Popped: ', Value);
      Value := Stack.Pop;
      Writeln('Popped: ', Value);
      Value := Stack.Pop;
      Writeln('Popped: ', Value);
    except
      on E: EStackEmpty do
        Writeln('Error: ', E.Message);
    end;
  finally
    Stack.Free;
  end;
end.
