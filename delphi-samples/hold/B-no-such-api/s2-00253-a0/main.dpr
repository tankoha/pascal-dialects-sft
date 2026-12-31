program ParseKeyValue;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TKeyValuePair = class
  public
    Key, Value: string;
  end;

var
  FileContent: TStringList;
  Dict: TDictionary<string, string>;
  Pair: TKeyValuePair;
  i: Integer;
begin
  FileContent := TStringList.Create;
  try
    FileContent.Add('name=Alice');
    FileContent.Add('age=30');
    FileContent.Add('invalid_line');
    FileContent.Add('city=New York');

    Dict := TDictionary<string, string>.Create([doOwnsValues]);

    for i := 0 to FileContent.Count - 1 do
    begin
      Pair := TKeyValuePair.Create;
      try
        if Pos('=', FileContent[i]) > 0 then
        begin
          Pair.Key := Copy(FileContent[i], 1, Pos('=', FileContent[i]) - 1);
          Pair.Value := Copy(FileContent[i], Pos('=', FileContent[i]) + 1, MaxInt);
          Dict.Add(Pair.Key, Pair.Value);
        end;
      finally
        Pair.Free;
      end;
    end;

    for var Key in Dict.Keys do
      Writeln(Key, '=', Dict[Key]);
  finally
    Dict.Free;
    FileContent.Free;
  end;
end.
