program StringReverser;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IStringProcessor = interface
    function Process(const Input: string): string;
  end;

  StringProcessor = class(TInterfacedObject, IStringProcessor)
  public
    function Process(const Input: string): string;
  end;

function StringProcessor.Process(const Input: string): string;
begin
  Result := '';
  for var i := Length(Input) downto 1 do
    Result := Result + Input[i];
end;

var
  processor: IStringProcessor;
  strings: array of string;
begin
  strings := ['Hello', 'World', 'Delphi'];
  processor := StringProcessor.Create;
  try
    for var s in strings do
      Writeln(processor.Process(s));
  finally
    processor := nil;
  end;
end.
