unit CommandParser;

interface

uses
  System.SysUtils, System.Classes;

type
  TCommandLetter = (clA, clB, clC);
  TCommand = record
    Letter: TCommandLetter;
    Number: Integer;
  end;

function ParseCommand(const S: string): TCommand;

implementation

function ParseCommand(const S: string): TCommand;
var
  Letter: Char;
  NumStr: string;
begin
  if Length(S) <> 2 then
    raise Exception.Create('Invalid command length');
  Letter := S[1];
  NumStr := S[2];
  case Letter of
    'A': Result.Letter := clA;
    'B': Result.Letter := clB;
    'C': Result.Letter := clC;
    else
      raise Exception.Create('Invalid letter');
  end;
  if not TryStrToInt(NumStr, Result.Number) then
    raise Exception.Create('Invalid number');
end;

end.
