program TextReport;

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
  end;

var
  People: TList<Person>;
  P: Person;
begin
  People := TList<Person>.Create;
  try
    P := Person.Create;
    P.Name := 'Alice';
    P.Age := 30;
    People.Add(P);

    P := Person.Create;
    P.Name := 'Bob';
    P.Age := 25;
    People.Add(P);

    P := Person.Create;
    P.Name := 'Charlie';
    P.Age := 35;
    People.Add(P);

    for var i := 0 to People.Count - 1 do
    begin
      P := People[i];
      try
        Writeln('Name: ', P.Name, ', Age: ', P.Age);
      finally
        P.Free;
      end;
    end;
  finally
    People.Free;
  end;
end.
