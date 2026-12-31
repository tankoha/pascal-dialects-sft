program TextProcessing;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.StrUtils;

type
  TextProcessor = class
  public
    function Process(const S: string): string; virtual;
  end;

  UpperCaseProcessor = class(TextProcessor)
  public
    function Process(const S: string): string; override;
  end;

  LowerCaseProcessor = class(TextProcessor)
  public
    function Process(const S: string): string; override;
  end;

function TextProcessor.Process(const S: string): string;
begin
  Result := S;
end;

function UpperCaseProcessor.Process(const S: string): string;
begin
  Result := UpperCase(S);
end;

function LowerCaseProcessor.Process(const S: string): string;
begin
  Result := LowerCase(S);
end;

var
  Input: string;
  Upper: UpperCaseProcessor;
  Lower: LowerCaseProcessor;
begin
  Input := 'Hello, World!';
  Upper := UpperCaseProcessor.Create;
  try
    Writeln(Upper.Process(Input));
  finally
    Upper.Free;
  end;
  Lower := LowerCaseProcessor.Create;
  try
    Writeln(Lower.Process(Input));
  finally
    Lower.Free;
  end;
end.
