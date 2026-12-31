program EmployeeProcessing;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TEmployee = record
    Name: string;
    Salary: Integer;
    constructor Create(AName: string; ASalary: Integer);
  end;

constructor TEmployee.Create(AName: string; ASalary: Integer);
begin
  Name := AName;
  Salary := ASalary;
end;

var
  Employees: TList<TEmployee>;
  Filtered: TList<TEmployee>;
  Total: Integer;
  i: Integer;
  Comparer: IComparer<TEmployee>;
begin
  Employees := TList<TEmployee>.Create;
  try
    Employees.Add(TEmployee.Create('Alice', 45000));
    Employees.Add(TEmployee.Create('Bob', 60000));
    Employees.Add(TEmployee.Create('Charlie', 55000));
    Employees.Add(TEmployee.Create('Diana', 70000));

    Filtered := TList<TEmployee>.Create;
    try
      for var E in Employees do
        if E.Salary > 50000 then
          Filtered.Add(E);

      Total := 0;
      for var E in Filtered do
        Total := Total + E.Salary;

      Comparer := TComparer<TEmployee>.Construct(function(const A, B: TEmployee): Integer
        begin
          if A.Salary > B.Salary then
            Result := -1
          else if A.Salary < B.Salary then
            Result := 1
          else
            Result := 0;
        end);
      Filtered.Sort(Comparer);

      Writeln('Employees with salary > 50000:');
      for i := 0 to Filtered.Count - 1 do
        Writeln(Filtered[i].Name, ': ', Filtered[i].Salary);

      Writeln('Total salary: ', Total);
    finally
      Filtered.Free;
    end;
  finally
    Employees.Free;
  end;
end.
