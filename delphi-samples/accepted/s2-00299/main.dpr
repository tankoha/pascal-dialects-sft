program TestPersonReport;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, PersonReport;

var
  people: TList<TPerson>;
  report: string;
  person: TPerson;
begin
  people := TList<TPerson>.Create;
  try
    person.Name := 'Alice';
    person.Age := 30;
    person.Address := '123 Main St';
    people.Add(person);

    person.Name := 'Bob';
    person.Age := 35;
    person.Address := '456 Oak Ave';
    people.Add(person);

    person.Name := 'Charlie';
    person.Age := 31;
    person.Address := '789 Pine Rd';
    people.Add(person);

    report := TPersonReport.GenerateReport(people);
    Write(report);
  finally
    people.Free;
  end;
end.
