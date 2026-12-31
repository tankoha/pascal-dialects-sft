program ParseCSV;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TEntry = record
    Name, AgeStr, ScoreStr: string;
    Age, Score: Integer;
  end;

var
  Entries: TList<TEntry>;
  Line: string;
  Parts: TStringArray;
  Entry: TEntry;
begin
  Entries := TList<TEntry>.Create;
  try
    while not Eof do
    begin
      ReadLn(Line);
      Parts := Line.Split([',']);
      if Length(Parts) = 3 then
      begin
        Entry.Name := Parts[0];
        Entry.AgeStr := Parts[1];
        Entry.ScoreStr := Parts[2];
        Entry.Age := StrToIntDef(Entry.AgeStr, 0);
        Entry.Score := StrToIntDef(Entry.ScoreStr, 0);
        Entries.Add(Entry);
      end;
    end;

    for var E in Entries do
      Writeln('Name: ', E.Name, ', Age: ', E.Age, ', Score: ', E.Score);
  finally
    Entries.Free;
  end;
end.
