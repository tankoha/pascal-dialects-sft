program StackDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TStack<T> = record
  private
    FList: TList<T>;
  public
    procedure Push(const Value: T);
    function Pop: T;
    function IsEmpty: Boolean;
    class function Make: TStack<T>; static;
  end;

class function TStack<T>.Make: TStack<T>;
begin
  Result.FList := TList<T>.Create;
end;

procedure TStack<T>.Push(const Value: T);
begin
  FList.Add(Value);
end;

function TStack<T>.Pop: T;
begin
  if IsEmpty then
    Result := Default(T)
  else
    Result := FList[FList.Count - 1];
  FList.Delete(FList.Count - 1);
end;

function TStack<T>.IsEmpty: Boolean;
begin
  Result := FList.Count = 0;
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

    while not Stack.IsEmpty do
    begin
      Value := Stack.Pop;
      WriteLn(Value);
    end;
  finally
    Stack.FList.Free;
  end;
end.
