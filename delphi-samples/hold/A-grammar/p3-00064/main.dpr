program RemoveDuplicates;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

const
  Input: array[0..3] of string = ('hello', '', 'world', '  hello');

var
  Unique: TDictionary<string, Boolean>;
  S: string;
begin
  Unique := TDictionary<string, Boolean>.Create;
  try
    for var Line in Input do
      if Line <> '' and Line.Trim <> '' then
        Unique.Add(Line, True);

    for var Key in Unique.Keys do
      Writeln(Key);
  finally
    Unique.Free;
  end;
end.
