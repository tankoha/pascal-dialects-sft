program InputSquare;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  InvalidInputException = class(Exception)
  public
    constructor Create(const Msg: string);
  end;

constructor InvalidInputException.Create(const Msg: string);
begin
  inherited Create(Msg);
end;

const
  Input: string = '42';

var
  Number: Integer;
begin
  try
    if not TryStrToInt(Input, Number) then
      raise InvalidInputException.Create('Invalid input: "' + Input + '" is not an integer');
    Writeln(Number * Number);
  except
    on E: InvalidInputException do
      Writeln(E.Message);
  end;
end.
