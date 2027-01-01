program EmployeeReport;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Generics.Defaults;

type
  TEmployee = class
  public
    Name: string;
    Salary: Double;
    constructor Create(Name: string; Salary: Double);
  end;

constructor TEmployee.Create(Name: string; Salary: Double);
begin
  Self.Name := Name;
  Self.Salary := Salary;
end;

var
  Employees: TList<TEmployee>;
  Employee: TEmployee;
  TotalSalary: Double;
  AverageSalary: Double;
begin
  Employees := TList<TEmployee>.Create;
  try
    Employees.Add(TEmployee.Create('Alice', 50000.0));
    Employees.Add(TEmployee.Create('Bob', 60000.0));
    Employees.Add(TEmployee.Create('Charlie', 45000.0));

    // Sort employees by salary in descending order
    Employees.Sort(TComparer<TEmployee>.Construct(
      function(const A, B: TEmployee): Integer
      begin
        if A.Salary > B.Salary then
          Result := -1
        else if A.Salary < B.Salary then
          Result := 1
        else
          Result := 0;
      end));

    // Calculate total and average salary
    TotalSalary := 0.0;
    for var Employee in Employees do
      TotalSalary := TotalSalary + Employee.Salary;
    AverageSalary := TotalSalary / Employees.Count;

    // Print summary report
    Writeln('Employee Report');
    Writeln('---------------');
    Writeln('Total Salary: ', TotalSalary:0:2);
    Writeln('Average Salary: ', AverageSalary:0:2);
    Writeln('Number of Employees: ', Employees.Count);

    // Print individual details
    Writeln();
    Writeln('Employees sorted by salary (descending):');
    for var Employee in Employees do
    begin
      Writeln(Employee.Name, ': ', Employee.Salary:0:2);
      Employee.Free;
    end;
  finally
    Employees.Free;
  end;
end.
