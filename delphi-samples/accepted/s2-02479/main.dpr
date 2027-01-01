program TestStack;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo, Containers;

var
  Stack: TStack;
begin
  Stack.Top := 0;
  Stack.Push(10);
  WriteLn('State after push 10: ', GetEnumName(TypeInfo(TStackState), Ord(Stack.State)));
  Stack.Push(20);
  WriteLn('State after push 20: ', GetEnumName(TypeInfo(TStackState), Ord(Stack.State)));
  Stack.Push(30);
  WriteLn('State after push 30: ', GetEnumName(TypeInfo(TStackState), Ord(Stack.State)));
  WriteLn('Popped: ', Stack.Pop);
  WriteLn('State after pop: ', GetEnumName(TypeInfo(TStackState), Ord(Stack.State)));
  WriteLn('Popped: ', Stack.Pop);
  WriteLn('State after pop: ', GetEnumName(TypeInfo(TStackState), Ord(Stack.State)));
  WriteLn('Popped: ', Stack.Pop);
  WriteLn('State after pop: ', GetEnumName(TypeInfo(TStackState), Ord(Stack.State)));
end.
