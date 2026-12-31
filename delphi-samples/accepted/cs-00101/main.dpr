program GenericStack;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  EStackEmpty = class(Exception);

  TStack<T> = record
  private
    FData: TList<T>;
  public
    class function Make: TStack<T>; static;
    procedure Free;
    procedure Push(const Value: T);
    function Pop: T;
    function Peek: T;
  end;

{ TStack<T> }

class function TStack<T>.Make: TStack<T>;
begin
  Result.FData := TList<T>.Create;
end;

procedure TStack<T>.Free;
begin
  FData.Free;
end;

procedure TStack<T>.Push(const Value: T);
begin
  FData.Add(Value);
end;

function TStack<T>.Pop: T;
begin
  if FData.Count = 0 then
    raise EStackEmpty.Create('Stack is empty');
  Result := FData[FData.Count - 1];
  FData.Delete(FData.Count - 1);
end;

function TStack<T>.Peek: T;
begin
  if FData.Count = 0 then
    raise EStackEmpty.Create('Stack is empty');
  Result := FData[FData.Count - 1];
end;

var
  Stack: TStack<Integer>;
  Value: Integer;
begin
  Stack := TStack<Integer>.Make;
  try
    Stack.Push(10);
    Stack.Push(20);
    Stack.Push(30);

    Writeln('Popped: ', Stack.Pop);
    Writeln('Popped: ', Stack.Pop);
    Writeln('Peeked: ', Stack.Peek);
    Writeln('Popped: ', Stack.Pop);
  except
    on E: EStackEmpty do
      Writeln('Error: ', E.Message);
  end;
  Stack.Free;
end.
