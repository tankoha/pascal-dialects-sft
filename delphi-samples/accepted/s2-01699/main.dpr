program TestCommandParser;

{$APPTYPE CONSOLE}

uses
  CommandParser, System.SysUtils;

var
  Commands: array[0..2] of string = ('A1', 'B2', 'X3');
  C: TCommand;
begin
  for var S in Commands do
  begin
    try
      C := ParseCommand(S);
      WriteLn('Parsed: ', S, ' -> Letter: ', Ord(C.Letter), ' Number: ', C.Number);
    except
      on E: Exception do
        WriteLn('Error parsing ', S, ': ', E.Message);
    end;
  end;
end.
