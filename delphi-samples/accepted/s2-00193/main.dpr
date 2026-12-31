program DictionaryDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  dict: TDictionary<string, Integer>;
  kv: TPair<string, Integer>;
begin
  dict := TDictionary<string, Integer>.Create;
  try
    dict.Add('apple', 5);
    dict.Add('banana', 3);
    dict.Add('orange', 7);

    for kv in dict do
      Writeln('Key: ', kv.Key, ' Value: ', kv.Value);
  finally
    dict.Free;
  end;
end.
