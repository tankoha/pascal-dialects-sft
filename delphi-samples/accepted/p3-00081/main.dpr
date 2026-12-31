program StringProcessors;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TextProcessor = class
  public
    function Process(const Text: string): string; virtual;
  end;

  UpperCaseProcessor = class(TextProcessor)
  public
    function Process(const Text: string): string; override;
  end;

  LowerCaseProcessor = class(TextProcessor)
  public
    function Process(const Text: string): string; override;
  end;

{ TextProcessor }

function TextProcessor.Process(const Text: string): string;
begin
  Result := Text;
end;

{ UpperCaseProcessor }

function UpperCaseProcessor.Process(const Text: string): string;
begin
  Result := Text.ToUpper;
end;

{ LowerCaseProcessor }

function LowerCaseProcessor.Process(const Text: string): string;
begin
  Result := Text.ToLower;
end;

var
  processors: array of TextProcessor;
  i: Integer;
  sampleText: string;
  result: string;
begin
  sampleText := 'Hello World!';

  SetLength(processors, 2);
  processors[0] := UpperCaseProcessor.Create;
  processors[1] := LowerCaseProcessor.Create;

  try
    for i := 0 to High(processors) do
    begin
      result := processors[i].Process(sampleText);
      Writeln(result);
    end;
  finally
    for i := 0 to High(processors) do
      processors[i].Free;
  end;
end.
