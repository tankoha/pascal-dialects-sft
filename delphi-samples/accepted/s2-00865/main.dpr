program PersonIntroductions;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Person = class
  private
    FName: string;
    FAge: Integer;
  public
    constructor Create(Name: string; Age: Integer);
    function Introduce: string;
  end;

{ Person }

constructor Person.Create(Name: string; Age: Integer);
begin
  FName := Name;
  FAge := Age;
end;

function Person.Introduce: string;
begin
  Result := 'My name is ' + FName + ' and I am ' + FAge.ToString + ' years old.';
end;

var
  People: TObjectList<Person>;
  P: Person;
  Index: Integer;
begin
  People := TObjectList<Person>.Create(True);
  try
    People.Add(Person.Create('Alice', 25));
    People.Add(Person.Create('Bob', 30));
    People.Add(Person.Create('Charlie', 35));

    Index := 1;
    for P in People do
    begin
      Writeln('Person ' + Index.ToString + ': ' + P.Introduce);
      Inc(Index);
    end;
  finally
    People.Free;
  end;
end.
