program StackDemo;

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
  Result := FItems[FItems.Count - 1];
  FItems.Delete(FItems.Count - 1);
end;

function TStack<T>.IsEmpty: Boolean;
begin
  Result := FItems.Count = 0;
end;

var
  Stack: TStack<String>;
  S: String;
begin
  Stack := TStack<String>.Create;
  try
    Stack.Push('First');
    Stack.Push('Second');
    Stack.Push('Third');

    while not Stack.IsEmpty do
    begin
      S := Stack.Pop;
      Writeln(S);
    end;
  finally
    Stack.Free;
  end;
end.
