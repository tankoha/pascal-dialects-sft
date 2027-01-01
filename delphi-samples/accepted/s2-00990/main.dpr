program ParseCSV;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  Person = record
    Name: string;
    Age: Integer;
    Job: string;
  end;

var
  Line: string;
  Fields: TStringList;
  P: Person;
  People: TList<Person>;
begin
  Line := 'John,25,Engineer';
  Fields := TStringList.Create;
  try
    Fields.Delimiter := ',';
    Fields.DelimitedText := Line;

    P.Name := Fields[0];
    P.Age := StrToInt(Fields[1]);
    P.Job := Fields[2];

    People := TList<Person>.Create;
    try
      People.Add(P);
      for var i := 0 to People.Count - 1 do
      begin
        P := People[i];
        WriteLn('Name: ', P.Name, ', Age: ', P.Age, ', Job: ', P.Job);
      end;
    finally
      People.Free;
    end;
  finally
    Fields.Free;
  end;
end.
