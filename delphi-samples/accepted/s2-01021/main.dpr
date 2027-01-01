program TObjectListExample;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TPerson = class
  private
    FName: string;
    FAge: Integer;
  public
    property Name: string read FName write FName;
    property Age: Integer read FAge write FAge;
  end;

var
  People: TObjectList<TPerson>;
  Person: TPerson;
begin
  People := TObjectList<TPerson>.Create(True); // OwnsObjects := True
  try
    Person := TPerson.Create;
    Person.Name := 'Alice'; Person.Age := 25;
    People.Add(Person);

    Person := TPerson.Create;
    Person.Name := 'Bob'; Person.Age := 30;
    People.Add(Person);

    Person := TPerson.Create;
    Person.Name := 'Charlie'; Person.Age := 35;
    People.Add(Person);

    for var i := 0 to People.Count - 1 do
    begin
      Person := People[i];
      Writeln('Name: ', Person.Name);
      Writeln('Age: ', Person.Age);
    end;
  finally
    People.Free;
  end;
end.
