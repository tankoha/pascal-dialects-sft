program TextProcessing;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TextProcessor = class
  public
    function Process(const Input: string): string; virtual;
  end;

  UpperCaseProcessor = class(TextProcessor)
  public
    function Process(const Input: string): string; override;
  end;

  LowerCaseProcessor = class(TextProcessor)
  public
    function Process(const Input: string): string; override;
  end;

{ TextProcessor }

function TextProcessor.Process(const Input: string): string;
begin
  Result := Input;
end;

{ UpperCaseProcessor }

function UpperCaseProcessor.Process(const Input: string): string;
begin
  Result := Input.ToUpper;
end;

{ LowerCaseProcessor }

function LowerCaseProcessor.Process(const Input: string): string;
begin
  Result := Input.ToLower;
end;

var
  processors: TList<TextProcessor>;
  processor: TextProcessor;
  inputText: string;
begin
  processors := TList<TextProcessor>.Create;
  try
    processors.Add(UpperCaseProcessor.Create);
    processors.Add(LowerCaseProcessor.Create);

    inputText := 'Hello World';
    for var i := 0 to processors.Count - 1 do
    begin
      processor := processors[i];
      try
        Writeln(processor.Process(inputText));
      finally
        processor.Free;
      end;
    end;
  finally
    processors.Free;
  end;
end.
