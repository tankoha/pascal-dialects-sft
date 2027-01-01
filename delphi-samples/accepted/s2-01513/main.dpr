program TextAnalyzerDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.StrUtils;

type
  TextAnalyzer = class
  public
    function CountWords(const Text: string): Integer;
  end;

{ TextAnalyzer }

function TextAnalyzer.CountWords(const Text: string): Integer;
var
  Words: TArray<string>;
begin
  Words := Text.Split([' ']);
  Result := Length(Words);
end;

var
  Analyzer: TextAnalyzer;
begin
  Analyzer := TextAnalyzer.Create;
  try
    Writeln(Analyzer.CountWords('Hello world from Delphi'));
  finally
    Analyzer.Free;
  end;
end.
