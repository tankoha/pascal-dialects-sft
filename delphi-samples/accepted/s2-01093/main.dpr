program StackDemo;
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
    procedure Push(const Item: T);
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

procedure Stack<T>.Push(const Item: T);
begin
  FItems.Add(Item);
end;

function Stack<T>.Pop: T;
begin
  Result := FItems[FItems.Count - 1];
  FItems.Delete(FItems.Count - 1);
end;

function Stack<T>.IsEmpty: Boolean;
begin
  Result := FItems.Count = 0;
end;

var
  S: Stack<Integer>;
begin
  S := Stack<Integer>.Create;
  try
    S.Push(10);
    S.Push(20);
    S.Push(30);

    Writeln(S.Pop); // Prints 30

    while not S.IsEmpty do
      Writeln(S.Pop);
    Writeln('Stack is empty: ', S.IsEmpty);
  finally
    S.Free;
  end;
end.
