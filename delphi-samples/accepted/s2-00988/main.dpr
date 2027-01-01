program TextReport;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TPerson = record
    Name, Gender: string;
    Age: Integer;
  end;

var
  people: TList<string>;
  person: TPerson;
  parts: TArray<string>;
  output: string;
begin
  people := TList<string>.Create;
  try
    people.Add('Alice,25,Female');
    people.Add('Bob,30,Male');
    people.Add('Charlie,22,Male');

    for var s in people do
    begin
      parts := s.Split([',']);
      person.Name := parts[0];
      person.Age := StrToIntDef(parts[1], 0);
      person.Gender := parts[2];

      output := Format('%s%-15s%5d%8s', [
        #9, // Tab character
        person.Name,
        person.Age,
        person.Gender
      ]);

      WriteLn(output);
    end;
  finally
    people.Free;
  end;
end.
