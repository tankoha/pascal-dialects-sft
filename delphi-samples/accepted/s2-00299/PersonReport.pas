unit PersonReport;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  TPerson = record
    Name: string;
    Age: Integer;
    Address: string;
  end;

  TPersonReport = class
  public
    class function GenerateReport(people: TList<TPerson>): string;
  end;

implementation

{ TPersonReport }

class function TPersonReport.GenerateReport(people: TList<TPerson>): string;
var
  count: Integer;
  totalAge: Integer;
  oldestAge: Integer;
  oldestName: string;
  i: Integer;
  person: TPerson;
begin
  count := people.Count;
  totalAge := 0;
  oldestAge := -1;
  oldestName := '';

  for i := 0 to count - 1 do
  begin
    person := people[i];
    totalAge := totalAge + person.Age;
    if (person.Age > oldestAge) or (oldestAge = -1) then
    begin
      oldestAge := person.Age;
      oldestName := person.Name;
    end;
  end;

  Result := 'People: ' + count.ToString + sLineBreak +
            'Average age: ' + (totalAge / count).ToString + '.00' + sLineBreak +
            'Oldest: ' + oldestName + sLineBreak;
end;

end.
