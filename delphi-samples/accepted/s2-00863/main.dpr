program StringSplitter;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TStringParts = record
    Length: Integer;
    Parts: TList<string>;
  end;

var
  inputStr: string;
  parts: TStringParts;
  splitted: TArray<string>;
  i: Integer;
begin
  inputStr := 'Hello World Delphi';
  splitted := inputStr.Split([' ']);

  parts.Length := inputStr.Length;
  parts.Parts := TList<string>.Create;
  try
    for i := 0 to High(splitted) do
      parts.Parts.Add(splitted[i]);

    Writeln('Length: ', parts.Length);
    Writeln('Parts:');
    for i := 0 to parts.Parts.Count - 1 do
      Writeln('  ', parts.Parts[i]);
  finally
    parts.Parts.Free;
  end;
end.
