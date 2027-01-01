program TestStringStack;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, StringStackUnit;

var
  Stack: TStringStack;
  Word: string;
begin
  Stack := TStringStack.Split('Hello world from Delphi', ' ');
  try
    while not Stack.IsEmpty do
    begin
      Word := Stack.Pop;
      Writeln(Word);
    end;
  finally
    Stack.Free;
  end;
end.
