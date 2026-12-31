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
  People: TList<TPerson>;
  P: TPerson;
begin
  People := TList<TPerson>.Create;
  try
    P.Name := 'Alice'; P.Age := 25; People.Add(P);
    P.Name := 'Bob'; P.Age := 30; People.Add(P);
    P.Name := 'Charlie'; P.Age := 35; People.Add(P);

    for P in People do
      Writeln('Name: ', P.Name, ', Age: ', P.Age);
  finally
    People.Free;
  end;
end.
