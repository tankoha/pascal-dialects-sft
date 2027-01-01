program RecordWithMethods;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPerson = record
    Name: String;
    Age: Integer;
    procedure Print;
  end;

procedure TPerson.Print;
begin
  WriteLn(Name, ' is ', Age, ' years old');
end;

var
  Person1, Person2: TPerson;
begin
  Person1.Name := 'Alice'; Person1.Age := 30;
  Person2.Name := 'Bob'; Person2.Age := 25;

  Person1.Print;
  Person2.Print;
end.
