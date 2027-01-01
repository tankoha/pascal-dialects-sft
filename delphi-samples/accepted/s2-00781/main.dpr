program GenericStack;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Stack<T> = class
  private
    FItems: TList<T>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Push(Item: T);
    function Pop: T;
    function IsEmpty: Boolean;
  end;

{ Stack<T> }

constructor Stack<T>.Create;
begin
  FItems := TList<T>.Create;
end;

destructor Stack<T>.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure Stack<T>.Push(Item: T);
begin
  FItems.Add(Item);
end;

function Stack<T>.Pop: T;
begin
  if IsEmpty then
    raise Exception.Create('Stack is empty');
  Result := FItems[FItems.Count - 1];
  FItems.Delete(FItems.Count - 1);
end;

function Stack<T>.IsEmpty: Boolean;
begin
  Result := FItems.Count = 0;
end;

var
  IntStack: Stack<Integer>;
  Value: Integer;
begin
  IntStack := Stack<Integer>.Create;
  try
    IntStack.Push(10);
    IntStack.Push(20);
    IntStack.Push(30);

    while not IntStack.IsEmpty do
    begin
      Value := IntStack.Pop;
      WriteLn(Value);
    end;
  finally
    IntStack.Free;
  end;
end.
