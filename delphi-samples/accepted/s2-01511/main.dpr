program ParseKeyValuePairs;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.StrUtils;

type
  TKeyValue = record
    Key, Value: string;
  end;

var
  inputLine: string;
  pairs: TList<TKeyValue>;
  dict: TDictionary<string, string>;
  kv: TKeyValue;
begin
  inputLine := 'name=Alice;age=30;city=New York';

  pairs := TList<TKeyValue>.Create;
  try
    for var part in inputLine.Split([';']) do
    begin
      kv.Key := part.Split(['='])[0];
      kv.Value := part.Split(['='])[1];
      pairs.Add(kv);
    end;

    dict := TDictionary<string, string>.Create;
    try
      for var kv in pairs do
        dict.Add(kv.Key, kv.Value);

      for var entry in dict do
        WriteLn(entry.Key + ': ' + entry.Value);
    finally
      dict.Free;
    end;
  finally
    pairs.Free;
  end;
end.
