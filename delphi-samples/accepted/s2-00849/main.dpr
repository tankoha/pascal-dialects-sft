program WordCounterDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TextProcessor = class
  public
    function ProcessText(const Text: string): string; virtual;
  end;

  WordCounter = class(TextProcessor)
  public
    function ProcessText(const Text: string): string; override;
  end;

{ TextProcessor }

function TextProcessor.ProcessText(const Text: string): string;
begin
  Result := 'Base text processor';
end;

{ WordCounter }

function WordCounter.ProcessText(const Text: string): string;
var
  Words: TArray<string>;
  Count: Integer;
begin
  Words := Text.Split([' ']);
  Count := 0;
  for var Word in Words do
    if Word <> '' then
      Inc(Count);
  Result := IntToStr(Count) + ' words';
end;

var
  Counter: WordCounter;
begin
  Counter := WordCounter.Create;
  try
    Writeln(Counter.ProcessText('Hello world from Delphi'));
  finally
    Counter.Free;
  end;
end.
