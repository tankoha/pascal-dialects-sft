program StringProcessor;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TextProcessor = class
  public
    function Process(const input: string): string; virtual;
  end;

  UpperCaseProcessor = class(TextProcessor)
  public
    function Process(const input: string): string; override;
  end;

  LowerCaseProcessor = class(TextProcessor)
  public
    function Process(const input: string): string; override;
  end;

{ TextProcessor }

function TextProcessor.Process(const input: string): string;
begin
  Result := input;
end;

{ UpperCaseProcessor }

function UpperCaseProcessor.Process(const input: string): string;
begin
  Result := input.ToUpper;
end;

{ LowerCaseProcessor }

function LowerCaseProcessor.Process(const input: string): string;
begin
  Result := input.ToLower;
end;

var
  input: string;
  processors: TList<TextProcessor>;
  processor: TextProcessor;
  i: Integer;
begin
  input := 'Hello World';
  processors := TList<TextProcessor>.Create;
  try
    processors.Add(UpperCaseProcessor.Create);
    processors.Add(LowerCaseProcessor.Create);
    for i := 0 to processors.Count - 1 do
    begin
      processor := processors[i];
      try
        Writeln(processor.Process(input));
      finally
        processor.Free;
      end;
    end;
  finally
    processors.Free;
  end;
end.
