program StringHelperProcessors;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TextProcessor = class
  public
    function Process(const Input: string): string; virtual;
  end;

  UppercaseProcessor = class(TextProcessor)
  public
    function Process(const Input: string): string; override;
  end;

  LowercaseProcessor = class(TextProcessor)
  public
    function Process(const Input: string): string; override;
  end;

{ TextProcessor }

function TextProcessor.Process(const Input: string): string;
begin
  Result := Input;
end;

{ UppercaseProcessor }

function UppercaseProcessor.Process(const Input: string): string;
begin
  Result := Input.ToUpper;
end;

{ LowercaseProcessor }

function LowercaseProcessor.Process(const Input: string): string;
begin
  Result := Input.ToLower;
end;

var
  processors: TList<TextProcessor>;
  inputStr: string;
  processedStr: string;
begin
  inputStr := 'Hello, World!';
  processors := TList<TextProcessor>.Create;
  try
    processors.Add(UppercaseProcessor.Create);
    processors.Add(LowercaseProcessor.Create);

    for var i := 0 to processors.Count - 1 do
    begin
      processedStr := processors[i].Process(inputStr);
      try
        Writeln(processedStr);
      finally
        processors[i].Free;
      end;
    end;
  finally
    processors.Free;
  end;
end.
