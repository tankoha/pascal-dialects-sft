program StringReverser;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IStringProcessor = interface
  ['{21E594D6-837B-4A43-935B-79C9B2E397A0}']
    function Process(const Input: string): string;
  end;

  StringProcessor = class(TInterfacedObject, IStringProcessor)
  public
    function Process(const Input: string): string;
  end;

{ StringProcessor }

function StringProcessor.Process(const Input: string): string;
var
  Reversed: string;
  ReverseFunc: reference to function(const S: string): string;
begin
  ReverseFunc := function(const S: string): string
  var
    I: Integer;
    Result: string;
  begin
    Result := '';
    for I := Length(S) downto 1 do
      Result := Result + S[I];
  end;

  Reversed := ReverseFunc(Input);
  Result := Reversed;
end;

var
  Processor: IStringProcessor;
begin
  Processor := StringProcessor.Create;
  try
    Writeln(Processor.Process('Hello, World!'));
  finally
    Processor := nil;
  end;
end.
