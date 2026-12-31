program GenericRecordDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPerson<T> = record
    Name: T;
    Age: Integer;
  end;

var
  Person: TPerson<string>;
begin
  Person.Name := 'Alice';
  Person.Age := 30;
  Writeln('Name: ', Person.Name, ', Age: ', Person.Age);
end.
