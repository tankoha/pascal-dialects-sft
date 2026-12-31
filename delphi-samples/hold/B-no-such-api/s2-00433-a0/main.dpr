program ParserDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Parser = class
  public
    function Parse(const Input: string): TList<string>;
  end;

{ Parser }

function Parser.Parse(const Input: string): TList<string>;
var
  Words: TList<string>;
  CurrentWord: string;
begin
  Words := TList<string>.Create;
  try
    for var Word in Input.Split([' ']).ToArray do
    begin
      if Word <> '' then
        Words.Add(Word);
    end;
    Result := Words;
  except
    Words.Free;
    raise;
  end;
end;

var
  ParserInstance: Parser;
  WordList: TList<string>;
begin
  ParserInstance := Parser.Create;
  try
    WordList := ParserInstance.Parse('hello world this is a test');
    try
      for var Word in WordList do
        Writeln(Word);
    finally
      WordList.Free;
    end;
  finally
    ParserInstance.Free;
  end;
end.
