program EmployeeInfo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  Person = class
  private
    FName: string;
  public
    property Name: string read FName write FName;
  end;

  Employee = class(Person)
  private
    FDepartment: string;
  public
    property Department: string read FDepartment write FDepartment;
  end;

var
  Emp: Employee;
begin
  Emp := Employee.Create;
  try
    Emp.Name := 'Alice';
    Emp.Department := 'Engineering';
    WriteLn('Name: ' + Emp.Name + ', Department: ' + Emp.Department);
  finally
    Emp.Free;
  end;
end.
