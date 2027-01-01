program CSVParser;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TPerson = record
    Name: string;
    Age: Integer;
  end;

var
  People: TList<TPerson>;
  Lines: array[0..2] of string;
  Parts: TArray<string>;
  P: TPerson;
  Count: Integer;
begin
  People := TList<TPerson>.Create;
  try
    Lines[0] := 'Alice,17';
    Lines[1] := 'Bob,25';
    Lines[2] := 'Charlie,30';

    for var Line in Lines do
    begin
      Parts := Line.Split([',']);
      if Length(Parts) >= 2 then
      begin
        P.Name := Parts[0];
        P.Age := StrToIntDef(Parts[1], 0);
        People.Add(P);
      end;
    end;

    Count := 0;
    for var Person in People do
      if Person.Age > 18 then
        Inc(Count);
    Writeln(Count);
  finally
    People.Free;
  end;
end.
