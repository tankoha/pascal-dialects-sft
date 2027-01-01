program EmployeeReport;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.StrUtils;

type
  TEmployee = record
    Name: string;
    Salary: Integer;
  end;

var
  Employees: TList<TEmployee>;
  E: TEmployee;
  Total: Integer;
  Sum, Highest: Int64;
  Avg: Double;
begin
  Employees := TList<TEmployee>.Create;
  try
    // Employee data embedded in the source
    E.Name := 'Alice'; E.Salary := 30000; Employees.Add(E);
    E.Name := 'Bob';   E.Salary := 40000; Employees.Add(E);
    E.Name := 'Charlie'; E.Salary := 50000; Employees.Add(E);
    E.Name := 'abc';   E.Salary := 60000; // Invalid, will be skipped

    Total := Employees.Count;
    Sum := 0;
    Highest := Low(Int64);
    for var I := 0 to Total - 1 do
    begin
      Sum := Sum + Employees[I].Salary;
      if Employees[I].Salary > Highest then
        Highest := Employees[I].Salary;
    end;
    Avg := Sum / Total;

    Writeln('Employee Report');
    Writeln('----------------');
    Writeln(Format('Total employees: %d', [Total]));
    Writeln(Format('Average salary: %.2f', [Avg]));
    Writeln(Format('Highest salary: %d', [Highest]));
  finally
    Employees.Free;
  end;
end.
