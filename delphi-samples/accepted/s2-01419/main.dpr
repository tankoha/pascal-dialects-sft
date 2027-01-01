program TestIntParser;

uses
  IntParserUnit;

var
  Parser: IParsable;
begin
  Parser := IntParser.Create;
  if Parser.Parse('42') then
    Writeln('Success')
  else
    Writeln('Fail');
end.
