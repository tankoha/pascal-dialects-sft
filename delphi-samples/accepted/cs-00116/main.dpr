program PeopleGreetings;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TPerson = class
  private
    FName: string;
    FAge: Integer;
  public
    constructor Create(Name: string; Age: Integer);
    procedure Greet;
  end;

constructor TPerson.Create(Name: string; Age: Integer);
begin
  FName := Name;
  FAge := Age;
end;

procedure TPerson.Greet;
begin
  WriteLn('Hello, I am ', FName, ', ', FAge, ' years old.');
end;

var
  people: TList<TPerson>;
  person: TPerson;
begin
  people := TList<TPerson>.Create;
  try
    people.Add(TPerson.Create('Alice', 30));
    people.Add(TPerson.Create('Bob', 25));

    for var i := 0 to people.Count - 1 do
    begin
      person := people[i];
      try
        person.Greet;
      finally
        person.Free;
      end;
    end;
  finally
    people.Free;
  end;
end.
