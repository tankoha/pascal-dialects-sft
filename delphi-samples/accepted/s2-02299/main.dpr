program TestIntStack;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, IntStack;

var
  Stack: TIntStack;
  Value: Integer;
begin
  Stack.Count := 0;

  Stack.Push(10);
  Stack.Push(20);
  Stack.Push(30);

  WriteLn('Stack is empty: ', BoolToStr(Stack.IsEmpty, True));

  Value := Stack.Pop;
  WriteLn('Popped: ', Value);

  Value := Stack.Pop;
  WriteLn('Popped: ', Value);

  WriteLn('Stack is empty: ', BoolToStr(Stack.IsEmpty, True));
end.
