program PersonList;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Person = class
  private
    FName: string;
    FAge: Integer;
  public
    property Name: string read FName write FName;
    property Age: Integer read FAge write FAge;
    procedure Print;
  end;

procedure Person.Print;
begin
  WriteLn(Name, ' is ', Age, ' years old.');
end;

var
  People: TList<Person>;
begin
  People := TList<Person>.Create;
  try
    People.Add(Person.Create);
    People[0].Name := 'Alice';
    People[0].Age := 30;

    People.Add(Person.Create);
    People[1].Name := 'Bob';
    People[1].Age := 25;

    for var P in People do
      P.Print;
  finally
    for var P in People do
      P.Free;
    People.Free;
  end;
end.
