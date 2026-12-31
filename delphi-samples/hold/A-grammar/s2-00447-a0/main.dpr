program AnonymousParser;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IParser = interface
    function Parse(const Input: string): Integer;
  end;

  IntParser = class(TInterfacedObject, IParser)
  public
    function Parse(const Input: string): Integer;
  end;

{ IntParser }

function IntParser.Parse(const Input: string): Integer;
begin
  Result := StrToInt(Input);
end;

var
  Parser: IParser;
  Number: Integer;
begin
  Parser := (function: IParser
    begin
      Result := IntParser.Create as IParser;
    end)();
  try
    Number := Parser.Parse('456');
    Writeln(Number);
  finally
    Parser := nil;
  end;
end.
