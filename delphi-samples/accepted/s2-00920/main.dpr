program TestLineParser;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, LineParserUnit;

var
  Parser: TLineParser;
  Parsed: TParsedLine;
  Word: string;
begin
  Parser := TLineParser.Create;
  try
    Parsed := Parser.Parse('hello world');
    for Word in Parsed.Words do
      WriteLn(Word);
  finally
    Parser.Free;
  end;
end.
