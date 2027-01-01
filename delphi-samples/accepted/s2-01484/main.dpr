program StringProcessorDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TStringFunc = reference to function(const S: string): string;

  StringProcessor = class
  public
    procedure ProcessStrings(const Strings: TList<string>; const Processor: TStringFunc);
  end;

procedure StringProcessor.ProcessStrings(const Strings: TList<string>; const Processor: TStringFunc);
var
  i: Integer;
  processed: string;
begin
  for i := 0 to Strings.Count - 1 do
  begin
    processed := Processor(Strings[i]);
    Writeln(processed);
  end;
end;

var
  processor: StringProcessor;
  strings: TList<string>;
begin
  processor := StringProcessor.Create;
  try
    strings := TList<string>.Create;
    try
      strings.Add('hello');
      strings.Add('world');
      strings.Add('delphi');

      processor.ProcessStrings(strings, function(const s: string): string
        begin
          Result := s.ToUpper + '!';
        end);
    finally
      strings.Free;
    end;
  finally
    processor.Free;
  end;
end.
