program TextProcessor;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  ITextProcessor = interface
  ['{E208B8B2-1234-4567-89AB-CDEF01234567}']
    function Process(const Input: string): string;
  end;

  EmptyInputException = class(Exception)
  end;

  UpperCaseProcessor = class(TInterfacedObject, ITextProcessor)
  public
    function Process(const Input: string): string;
  end;

  LowerCaseProcessor = class(TInterfacedObject, ITextProcessor)
  public
    function Process(const Input: string): string;
  end;

{ UpperCaseProcessor }

function UpperCaseProcessor.Process(const Input: string): string;
begin
  if Input = '' then
    raise EmptyInputException.Create('Input string is empty');
  Result := Input.ToUpper;
end;

{ LowerCaseProcessor }

function LowerCaseProcessor.Process(const Input: string): string;
begin
  if Input = '' then
    raise EmptyInputException.Create('Input string is empty');
  Result := Input.ToLower;
end;

var
  Input: string;
  Upper: ITextProcessor;
  Lower: ITextProcessor;
begin
  try
    Input := 'Hello World';

    try
      Upper := UpperCaseProcessor.Create;
      Lower := LowerCaseProcessor.Create;

      try
        Writeln('Upper case: ', Upper.Process(Input));
        Writeln('Lower case: ', Lower.Process(Input));
      finally
        Upper := nil;
        Lower := nil;
      end;
    except
      on E: EmptyInputException do
        Writeln('Error: Input string is empty');
    end;
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
