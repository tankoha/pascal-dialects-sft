program StringProcessing;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TStringProcessor = class
  public
    function Process(const S: string): string; virtual;
  end;

  TUpperCaseProcessor = class(TStringProcessor)
  public
    function Process(const S: string): string; override;
  end;

  TLowerCaseProcessor = class(TStringProcessor)
  public
    function Process(const S: string): string; override;
  end;

{ TStringProcessor }

function TStringProcessor.Process(const S: string): string;
begin
  Result := S;
end;

{ TUpperCaseProcessor }

function TUpperCaseProcessor.Process(const S: string): string;
begin
  Result := S.ToUpper;
end;

{ TLowerCaseProcessor }

function TLowerCaseProcessor.Process(const S: string): string;
begin
  Result := S.ToLower;
end;

var
  Processor: TStringProcessor;
  Result: string;
begin
  Processor := TUpperCaseProcessor.Create;
  try
    Result := Processor.Process('Hello World');
    Writeln(Result);
  finally
    Processor.Free;
  end;

  Processor := TLowerCaseProcessor.Create;
  try
    Result := Processor.Process('HELLO WORLD');
    Writeln(Result);
  finally
    Processor.Free;
  end;
end.
