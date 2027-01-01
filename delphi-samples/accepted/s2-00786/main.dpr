program PersonList;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TPerson = record
    Name: string;
    Age: Integer;
  end;

var
  Persons: TList<TPerson>;
  P: TPerson;
begin
  Persons := TList<TPerson>.Create;
  try
    P.Name := 'Alice'; P.Age := 30; Persons.Add(P);
    P.Name := 'Bob'; P.Age := 25; Persons.Add(P);
    P.Name := 'Charlie'; P.Age := 35; Persons.Add(P);

    for var i := 0 to Persons.Count - 1 do
      Writeln('Name: ', Persons[i].Name, ', Age: ', Persons[i].Age);
  finally
    Persons.Free;
  end;
end.
