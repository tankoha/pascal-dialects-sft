program EmployeeDetails;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  Employee = class
  public
    function GetDetails: string; virtual;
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

function Employee.GetDetails: string;
begin
  Result := 'Employee details';
end;

{ Manager }

function Manager.GetDetails: string;
begin
  Result := 'Manager details';
end;

{ Developer }

function Developer.GetDetails: string;
begin
  Result := 'Developer details';
end;

var
  employees: TList<Employee>;
  currentEmployee: Employee;
begin
  employees := TList<Employee>.Create;
  try
    employees.Add(Manager.Create);
    employees.Add(Developer.Create);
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
