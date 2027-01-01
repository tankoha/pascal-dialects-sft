program StackTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, StackUnit;

var
  Stack: TStack;
  Log: TStringList;
  I: Integer;
begin
  Stack := TStack.Create;
  try
    Stack.Push(10);
    Stack.Push(20);
    Stack.Push(30);
    Writeln('Popped:', Stack.Pop);
    Writeln('IsEmpty:', Stack.IsEmpty);
    Log := Stack.GetLog;
    for I := 0 to Log.Count - 1 do
      Writeln(Log[I]);
  finally
    Stack.Free;
  end;
end.
