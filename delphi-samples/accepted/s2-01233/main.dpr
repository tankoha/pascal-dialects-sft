program EmployeeReport;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Employee = class
  private
    FName: string;
    FSalary: Integer;
  protected
    procedure SetName(const Value: string);
    procedure SetSalary(Value: Integer);
  public
    property Name: string read FName write SetName;
    property Salary: Integer read FSalary write SetSalary;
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

procedure Employee.SetName(const Value: string);
begin
  FName := Value;
end;

procedure Employee.SetSalary(Value: Integer);
begin
  FSalary := Value;
end;

function Employee.GetDetails: string;
begin
  Result := 'Employee: ' + FName + ', Salary: ' + FSalary.ToString;
end;

{ Manager }

function Manager.GetDetails: string;
begin
  Result := 'Manager: ' + Name + ', Salary: ' + Salary.ToString;
end;

{ Developer }

function Developer.GetDetails: string;
begin
  Result := 'Developer: ' + Name + ', Salary: ' + Salary.ToString;
end;

var
  Employees: TList<Employee>;
  Emp: Employee;
begin
  Employees := TList<Employee>.Create;
  try
    Emp := Manager.Create;
    Emp.Name := 'Alice';
    Emp.Salary := 90000;
    Employees.Add(Emp);

    Emp := Developer.Create;
    Emp.Name := 'Bob';
    Emp.Salary := 75000;
    Employees.Add(Emp);

    Writeln('EMPLOYEE REPORT');
    Writeln('--------------');
    for var i := 0 to Employees.Count - 1 do
    begin
      Emp := Employees[i];
      try
        Writeln(Emp.GetDetails);
      finally
        Emp.Free;
      end;
    end;
  finally
    Employees.Free;
  end;
end.
