program WordCounterDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TextProcessor = class
  public
    function Process(const Text: string): string; virtual;
  end;

  WordCounter = class(TextProcessor)
  public
    function Process(const Text: string): string; override;
  end;

{ TextProcessor }

function TextProcessor.Process(const Text: string): string;
begin
  Result := 'Base processor result';
end;

{ WordCounter }

function WordCounter.Process(const Text: string): string;
var
  Words: TArray<string>;
  Count: Integer;
begin
  Words := Text.Split([' ']);
  Count := Length(Words);
  Result := IntToStr(Count);
end;

var
  Counter: WordCounter;
  ResultText: string;
begin
  Counter := WordCounter.Create;
  try
    ResultText := Counter.Process('Hello world from Delphi');
    Writeln(ResultText);
  finally
    Counter.Free;
  end;
end.
