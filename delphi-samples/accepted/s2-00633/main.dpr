program EmployeeReport;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  Employee = class
  private
    FName: string;
    FSalary: Integer;
  public
    property Name: string read FName write FName;
    property Salary: Integer read FSalary write FSalary;
    procedure PrintReport; virtual;
  end;

  Manager = class(Employee)
  private
    FBonus: Integer;
  public
    property Bonus: Integer read FBonus write FBonus;
    procedure PrintReport; override;
  end;

{ Employee }

procedure Employee.PrintReport;
begin
  Writeln(Format('%s %8d', [Name, Salary]));
end;

{ Manager }

procedure Manager.PrintReport;
begin
  Writeln(Format('%s %8d %8d', [Name, Salary, Bonus]));
end;

var
  Employees: TObjectList<Employee>;
  E: Employee;
begin
  Employees := TObjectList<Employee>.Create;
  try
    Employees.Add(Employee.Create);
    Employees.Items[0].Name := 'Alice';
    Employees.Items[0].Salary := 50000;

    Employees.Add(Manager.Create);
    Employees.Items[1].Name := 'Bob';
    Employees.Items[1].Salary := 60000;
    Manager(Employees.Items[1]).Bonus := 10000;

    Employees.Add(Employee.Create);
    Employees.Items[2].Name := 'Charlie';
    Employees.Items[2].Salary := 55000;

    Writeln('Employee Report');
    Writeln('----------------');
    Writeln(Format('%s %8s %8s', ['Name', 'Salary', 'Bonus']));
    Writeln('----------------');

    for E in Employees do
      E.PrintReport;
  finally
    Employees.Free;
  end;
end.
