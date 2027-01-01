program RecordWithMethod;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPerson = record
    Name: string;
    Age: Integer;
    procedure PrintInfo;
  end;

procedure TPerson.PrintInfo;
begin
  WriteLn(Format('Name: %s, Age: %d', [Name, Age]));
end;

var
  Person: TPerson;
begin
  Person.Name := 'Alice';
  Person.Age := 30;
  Person.PrintInfo;
end.
