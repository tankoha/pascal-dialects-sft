program IntListParserDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Parser = class
  public
    function Parse(const Input: string): Integer; virtual;
  end;

  IntListParser = class(Parser)
  public
    function Parse(const Input: string): Integer; override;
  end;

{ Parser }

function Parser.Parse(const Input: string): Integer;
begin
  Result := 0;
end;

{ IntListParser }

function IntListParser.Parse(const Input: string): Integer;
var
  Tokens: TArray<string>;
  Sum: Integer;
  I: Integer;
begin
  Tokens := Input.Split([',']);
  Sum := 0;
  for I := 0 to High(Tokens) do
    Sum := Sum + StrToInt(Tokens[I]);
  Result := Sum;
end;

var
  Parser: IntListParser;
  Sum: Integer;
begin
  Parser := IntListParser.Create;
  try
    Sum := Parser.Parse('1,2,3,4,5');
    Writeln('Sum: ', Sum);
  finally
    Parser.Free;
  end;
end.
