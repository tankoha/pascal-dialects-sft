program StringCaseConverter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TextProcessor = class
  public
    function Process(const Input: string): string; virtual;
  end;

  UpperCaseConverter = class(TextProcessor)
  public
    function Process(const Input: string): string; override;
  end;

  LowerCaseConverter = class(TextProcessor)
  public
    function Process(const Input: string): string; override;
  end;

{ TextProcessor }

function TextProcessor.Process(const Input: string): string;
begin
  Result := Input;
end;

{ UpperCaseConverter }

function UpperCaseConverter.Process(const Input: string): string;
begin
  Result := Input.ToUpper;
end;

{ LowerCaseConverter }

function LowerCaseConverter.Process(const Input: string): string;
begin
  Result := Input.ToLower;
end;

var
  processors: TList<TextProcessor>;
  input: string;
begin
  processors := TList<TextProcessor>.Create;
  try
    processors.Add(UpperCaseConverter.Create);
    processors.Add(LowerCaseConverter.Create);

    input := 'Hello World';
    for var processor in processors do
      try
        Writeln(processor.Process(input));
      finally
        processor.Free;
      end;
  finally
    processors.Free;
  end;
end.
