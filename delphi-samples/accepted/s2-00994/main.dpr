program EmployeeReport;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TEmployee = record
    Name: string;
    Salary: Integer;
  end;

  IReportGenerator = interface
    procedure GenerateReport(employees: TList<TEmployee>);
  end;

  TReportGenerator = class(TInterfacedObject, IReportGenerator)
  public
    procedure GenerateReport(employees: TList<TEmployee>);
  end;

{ TReportGenerator }

procedure TReportGenerator.GenerateReport(employees: TList<TEmployee>);
var
  emp: TEmployee;
  bonus: Integer;
begin
  for emp in employees do
  begin
    try
      if emp.Salary > 50000 then
        bonus := emp.Salary div 10
      else
        bonus := emp.Salary div 20;
      Writeln('Employee: ', emp.Name, ', Salary: ', emp.Salary, ', Bonus: ', bonus);
    except
      on E: Exception do
        Writeln('Error processing employee ', emp.Name, ': ', E.Message);
    end;
  end;
end;

var
  employees: TList<TEmployee>;
  emp: TEmployee;
  generator: IReportGenerator;
begin
  employees := TList<TEmployee>.Create;
  try
    emp.Name := 'Alice'; emp.Salary := 60000; employees.Add(emp);
    emp.Name := 'Bob'; emp.Salary := 45000; employees.Add(emp);
    emp.Name := 'Charlie'; emp.Salary := 55000; employees.Add(emp);

    generator := TReportGenerator.Create;
    try
      generator.GenerateReport(employees);
    finally
      generator := nil;
    end;
  finally
    employees.Free;
  end;
end.
