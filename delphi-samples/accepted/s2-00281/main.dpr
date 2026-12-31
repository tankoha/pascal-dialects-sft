program EmployeeReport;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TEmployee = record
    Name: string;
    Salary: Double;
  end;

var
  Employees: TList<TEmployee>;
  E: TEmployee;
  Total, Count: Integer;
begin
  Employees := TList<TEmployee>.Create;
  try
    E.Name := 'Alice'; E.Salary := 50000; Employees.Add(E);
    E.Name := 'Bob'; E.Salary := 60000; Employees.Add(E);
    E.Name := 'Charlie'; E.Salary := 70000; Employees.Add(E);

    Total := 0;
    Count := 0;
    for var Emp in Employees do
    begin
      Inc(Count);
      Total := Total + Round(Emp.Salary);
    end;

    Writeln('Employee Report');
    Writeln('Total employees: ', Count);
    Writeln('Total salary: ', Total);
    if Count > 0 then
      Writeln('Average salary: ', Total / Count : 0 : 2)
    else
      Writeln('Average salary: 0.00');
  finally
    Employees.Free;
  end;
end.
