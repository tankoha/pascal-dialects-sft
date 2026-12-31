program AnonymousParser;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IParser = interface
    ['{8A3D5C10-1111-4222-8333-0123456789AB}']
    function Parse(const Input: string): Integer;
  end;

  IntParser = class(TInterfacedObject, IParser)
  public
    function Parse(const Input: string): Integer;
  end;

  TParserFactory = reference to function: IParser;

{ IntParser }

function IntParser.Parse(const Input: string): Integer;
begin
  Result := StrToInt(Input);
end;

var
  Parser: IParser;
  Number: Integer;
  Factory: TParserFactory;
begin
  Factory := function: IParser
    begin
      Result := IntParser.Create as IParser;
    end;
  Parser := Factory();
  try
    Number := Parser.Parse('456');
    Writeln(Number);
  finally
    Parser := nil;
  end;
end.
