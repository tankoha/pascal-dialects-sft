program GenericStackDemo;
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
    function Size: Integer;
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

function TStack<T>.Size: Integer;
begin
  Result := FItems.Count;
end;

var
  IntStack: TStack<Integer>;
  StrStack: TStack<string>;
  I: Integer;
  S: string;
begin
  IntStack := TStack<Integer>.Create;
  try
    IntStack.Push(10);
    IntStack.Push(20);
    IntStack.Push(30);

    Writeln('Integer Stack:');
    while IntStack.Size > 0 do
    begin
      I := IntStack.Pop;
      Writeln(I);
    end;

    StrStack := TStack<string>.Create;
    try
      StrStack.Push('Hello');
      StrStack.Push('World');
      StrStack.Push('Delphi');

      Writeln('String Stack:');
      while StrStack.Size > 0 do
      begin
        S := StrStack.Pop;
        Writeln(S);
      end;
    finally
      StrStack.Free;
    end;
  finally
    IntStack.Free;
  end;
end.
