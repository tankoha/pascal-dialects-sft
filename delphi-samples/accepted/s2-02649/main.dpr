program TestStringProcessor;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, StringProcessor;

type
  TStrings = TList<string>;

var
  Processor: TStringUppercase;
  Strings: TStrings;
  UppercaseTransformer: TStringTransformer;
begin
  Strings := TStrings.Create;
  try
    Strings.Add('hello');
    Strings.Add('world');
    Strings.Add('delphi');

    UppercaseTransformer := function(const S: string): string begin Result := S.ToUpper; end;

    Processor := TStringUppercase.Create;
    try
      for var i := 0 to Strings.Count - 1 do
        Strings[i] := Processor.Process(Strings[i], UppercaseTransformer);
      for var S in Strings do
        Writeln(S);
    finally
      Processor.Free;
    end;
  finally
    Strings.Free;
  end;
end.
