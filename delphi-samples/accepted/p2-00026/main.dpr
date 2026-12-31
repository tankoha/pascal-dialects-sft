program EmployeeDetails;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  Employee = class
  private
    FName: string;
    FSalary: Integer;
  public
    constructor Create(Name: string; Salary: Integer);
    function GetDetails: string; virtual;
    property Name: string read FName;
    property Salary: Integer read FSalary;
  end;

  Manager = class(Employee)
  public
    function GetDetails: string; override;
  end;

  Developer = class(Employee)
  public
    function GetDetails: string; override;
  end;

{ Employee }

constructor Employee.Create(Name: string; Salary: Integer);
begin
  FName := Name;
  FSalary := Salary;
end;

function Employee.GetDetails: string;
begin
  Result := Format('Employee: %s, Salary: %d', [FName, FSalary]);
end;

{ Manager }

function Manager.GetDetails: string;
begin
  Result := Format('Manager: %s, Salary: %d', [Name, Salary]);
end;

{ Developer }

function Developer.GetDetails: string;
begin
  Result := Format('Developer: %s, Salary: %d', [Name, Salary]);
end;

var
  employees: TList<Employee>;
  currentEmployee: Employee;
begin
  employees := TList<Employee>.Create;
  try
    employees.Add(Manager.Create('Alice', 80000));
    employees.Add(Developer.Create('Bob', 70000));
    for var i := 0 to employees.Count - 1 do
    begin
      currentEmployee := employees[i];
      try
        Writeln(currentEmployee.GetDetails);
      finally
        currentEmployee.Free;
      end;
    end;
  finally
    employees.Free;
  end;
end.
