program EmployeeReport;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math, System.Generics.Defaults;

type
  ENegativeSalary = class(Exception);

  TEmployee = record
    Name: string;
    Salary: Double;
  end;

  TReportGenerator = record
    class function CalculateBonus<T>(const Value: T): Double; static;
  end;

class function TReportGenerator.CalculateBonus<T>(const Value: T): Double;
begin
  Result := Double(Value) * 0.1;
end;

var
  Employees: array of TEmployee;
  Bonus: Double;
begin
  SetLength(Employees, 2);
  Employees[0].Name := 'Alice';
  Employees[0].Salary := 50000;
  Employees[1].Name := 'Bob';
  Employees[1].Salary := 60000;

  Writeln('Employee Report');
  Writeln('---------------');
  Writeln('Name     Salary    Bonus');
  Writeln('----     ------    -----');

  for var Emp in Employees do
  begin
    try
      if Emp.Salary < 0 then
        raise ENegativeSalary.CreateFmt('Negative salary for %s', [Emp.Name]);
      Bonus := TReportGenerator.CalculateBonus<Double>(Emp.Salary);
      Writeln(Format('%s %10.2f %8.2f', [Emp.Name, Emp.Salary, Bonus]));
    except
      on E: ENegativeSalary do
        Writeln(Format('%s %s', [Emp.Name, E.Message]));
    end;
  end;
end.
