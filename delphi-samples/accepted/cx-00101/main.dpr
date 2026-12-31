program StackOperations;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  EStackEmpty = class(Exception);

  TStackOps = class
  public
    class function PopOrFail<T>(Stack: TStack<T>): T;
  end;

{ TStackOps }

class function TStackOps.PopOrFail<T>(Stack: TStack<T>): T;
begin
  if Stack.Count = 0 then
    raise EStackEmpty.Create('stack is empty');
  Result := Stack.Pop;
end;

var
  IntStack: TStack<Integer>;
  StrStack: TStack<string>;
  Value: Integer;
begin
  IntStack := TStack<Integer>.Create;
  try
    IntStack.Push(10);
    IntStack.Push(20);
    IntStack.Push(30);

    for var i := 0 to 3 do
    begin
      try
        Value := TStackOps.PopOrFail<Integer>(IntStack);
        Writeln(Value);
      except
        on E: EStackEmpty do
          Writeln('Error: ', E.Message);
      end;
    end;
  finally
    IntStack.Free;
  end;

  StrStack := TStack<string>.Create;
  try
    StrStack.Push('last');

    for var i := 0 to 1 do
    begin
      try
        Writeln(TStackOps.PopOrFail<string>(StrStack));
      except
        on E: EStackEmpty do
          Writeln('Error: ', E.Message);
      end;
    end;
  finally
    StrStack.Free;
  end;
end.
