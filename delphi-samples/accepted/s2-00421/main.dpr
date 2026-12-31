program EmployeeManagerDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TEmployee = record
    ID: Integer;
    Name: string;
    Salary: Double;
  end;

  TEmployeeManager = class
  private
    FEmployees: TList<TEmployee>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddEmployee(const ID: Integer; const Name: string; const Salary: Double);
    procedure RemoveEmployee(const ID: Integer);
    procedure DisplayEmployees;
  end;

{ TEmployeeManager }

constructor TEmployeeManager.Create;
begin
  FEmployees := TList<TEmployee>.Create;
end;

destructor TEmployeeManager.Destroy;
begin
  FEmployees.Free;
  inherited;
end;

procedure TEmployeeManager.AddEmployee(const ID: Integer; const Name: string; const Salary: Double);
var
  Employee: TEmployee;
begin
  Employee.ID := ID;
  Employee.Name := Name;
  Employee.Salary := Salary;
  FEmployees.Add(Employee);
end;

procedure TEmployeeManager.RemoveEmployee(const ID: Integer);
var
  i: Integer;
begin
  for i := FEmployees.Count - 1 downto 0 do
  begin
    if FEmployees[i].ID = ID then
    begin
      FEmployees.Delete(i);
      Break;
    end;
  end;
end;

procedure TEmployeeManager.DisplayEmployees;
var
  Employee: TEmployee;
begin
  for Employee in FEmployees do
  begin
    WriteLn('ID: ', Employee.ID, ', Name: ', Employee.Name, ', Salary: ', Employee.Salary:0:2);
  end;
end;

var
  Manager: TEmployeeManager;
begin
  Manager := TEmployeeManager.Create;
  try
    Manager.AddEmployee(1, 'Alice', 50000);
    Manager.AddEmployee(2, 'Bob', 60000);
    Manager.AddEmployee(3, 'Charlie', 70000);

    Manager.RemoveEmployee(2);

    Manager.DisplayEmployees;
  finally
    Manager.Free;
  end;
end.
