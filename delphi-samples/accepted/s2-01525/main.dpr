program EmployeeSalaries;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

var
  employees: TDictionary<string, Integer>;
  e: TPair<string, Integer>;
begin
  employees := TDictionary<string, Integer>.Create;
  try
    employees.Add('E001', 50000);
    employees.Add('E002', 60000);
    employees.Add('E003', 70000);

    for e in employees do
      WriteLn('ID: ', e.Key, ', Salary: ', e.Value);
  finally
    employees.Free;
  end;
end.
