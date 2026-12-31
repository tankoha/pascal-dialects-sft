program StackPop;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  EStackEmpty = class(Exception)
  end;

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
begin
  IntStack := TStack<Integer>.Create;
  try
    IntStack.Push(10);
    IntStack.Push(20);
    IntStack.Push(30);

    try
      Writeln(TStackOps.PopOrFail<Integer>(IntStack));
      Writeln(TStackOps.PopOrFail<Integer>(IntStack));
      Writeln(TStackOps.PopOrFail<Integer>(IntStack));
      Writeln(TStackOps.PopOrFail<Integer>(IntStack));
    except
      on E: EStackEmpty do
        Writeln('Error: ', E.Message);
    end;

    StrStack := TStack<string>.Create;
    try
      StrStack.Push('last');

      try
        Writeln(TStackOps.PopOrFail<string>(StrStack));
        Writeln(TStackOps.PopOrFail<string>(StrStack));
      except
        on E: EStackEmpty do
          Writeln('Error: ', E.Message);
      end;
    finally
      StrStack.Free;
    end;
  finally
    IntStack.Free;
  end;
end.
