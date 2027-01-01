program FilterLines;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  EInputError = class(Exception);

var
  Lines: TList<string>;
  Line: string;
  i: Integer;
begin
  Lines := TList<string>.Create;
  try
    Lines.Add('hello');
    Lines.Add('');
    Lines.Add('world');
    Lines.Add('error: something went wrong');

    for i := 0 to Lines.Count - 1 do
    begin
      Line := Lines[i].Trim;
      if Line.Contains('error') then
        raise EInputError.Create('Encountered an error in input');
      if Line <> '' then
        Writeln(Line);
    end;
  except
    on E: EInputError do
      Writeln(E.Message);
  end;
  Lines.Free;
end.
