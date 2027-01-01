program TextProcessorDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.StrUtils;

type
  TextProcessor = class
  public
    function Process(const Text: string): string; virtual;
  end;

  UpperCaseProcessor = class(TextProcessor)
  public
    function Process(const Text: string): string; override;
  end;

function TextProcessor.Process(const Text: string): string;
begin
  Result := Text;
end;

function UpperCaseProcessor.Process(const Text: string): string;
begin
  Result := UpperCase(Text);
end;

var
  Processor: TextProcessor;
  ResultText: string;
begin
  Processor := UpperCaseProcessor.Create;
  try
    ResultText := Processor.Process('hello world');
    Writeln(ResultText);
  finally
    Processor.Free;
  end;
end.
