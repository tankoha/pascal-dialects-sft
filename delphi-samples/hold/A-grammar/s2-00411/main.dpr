program KeyValueParser;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  IParser = interface
    ['{C510A24A-7A0B-49FF-9722-64D12849C372}']
    function Parse(const Line: string): TPair<string, string>;
  end;

var
  Dict: TDictionary<string, string>;
  Parser: IParser;
  Line: string;
  Pair: TPair<string, string>;
begin
  Dict := TDictionary<string, string>.Create;
  try
    Parser := (procedure(const Line: string; out Result: TPair<string, string>)
      var
        Parts: TArray<string>;
        Pos: Integer;
      begin
        Pos := Pos('=', Line);
        if Pos = 0 then
          raise Exception.Create('Invalid line format');
        Parts := Line.Split(['=']);
        Result.Key := Parts[0];
        Result.Value := Parts[1];
      end) as IParser;

    if not FileExists('data.txt') then
      raise Exception.Create('File not found');
    with TStringList.Create do
    try
      LoadFromFile('data.txt');
      for var I := 0 to Count - 1 do
      begin
        Line := Strings[I];
        try
          Pair := Parser.Parse(Line);
          Dict.Add(Pair.Key, Pair.Value);
        except
          on E: Exception do
            Writeln('Error parsing line: ', Line);
        end;
      end;
    finally
      Free;
    end;

    for var K in Dict.Keys do
      Writeln(K, ': ', Dict[K]);
  finally
    Dict.Free;
  end;
end.
