program ReverseStrings;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  ITextProcessor = interface
    function Process(const Input: string): string;
  end;

  StringReverser = class(TInterfacedObject, ITextProcessor)
  public
    function Process(const Input: string): string;
  end;

{ StringReverser }

function StringReverser.Process(const Input: string): string;
begin
  Result := '';
  for var i := Length(Input) downto 1 do
    Result += Input[i];
end;

var
  strings: TList<string>;
  reverser: ITextProcessor;
begin
  strings := TList<string>.Create;
  try
    strings.Add('Hello');
    strings.Add('World');
    strings.Add('Delphi');

    reverser := StringReverser.Create;
    try
      for var i := 0 to strings.Count - 1 do
      begin
        strings[i] := reverser.Process(strings[i]);
        Writeln(strings[i]);
      end;
    finally
      reverser := nil;
    end;
  finally
    strings.Free;
  end;
end.
