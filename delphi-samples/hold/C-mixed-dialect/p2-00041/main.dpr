program EmployeeReport;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TEmployee = record
    ID: Integer;
    Name: string;
    Department: string;
    Salary: Double;
  end;

  TInvalidDataException = class(Exception);

var
  Employees: TList<TEmployee>;
  InputLine: string;
  Parts: TStringArray;
  E: TEmployee;
begin
  Employees := TList<TEmployee>.Create;
  try
    while not Eof do
    begin
      ReadLn(InputLine);
      Parts := InputLine.Split([' ']);
      try
        if Length(Parts) <> 4 then
          raise TInvalidDataException.Create('Invalid input format');
        E.ID := StrToIntDef(Parts[0], -1);
        E.Name := Parts[1];
        E.Department := Parts[2];
        E.Salary := StrToFloatDef(Parts[3], -1);
        if E.ID = -1 or E.Salary = -1 then
          raise TInvalidDataException.Create('Invalid numeric value');
        Employees.Add(E);
      except
        on E: TInvalidDataException do
          Writeln('Error: ', E.Message);
      end;
    end;

    WriteLn('ID'.PadRight(10) + 'Name'.PadRight(20) + 'Department'.PadRight(20) + 'Salary');
    WriteLn(StringOfChar('-', 60));

    for var Employee in Employees do
      WriteLn(
        Employee.ID.ToString.PadRight(10) +
        Employee.Name.PadRight(20) +
        Employee.Department.PadRight(20) +
        Employee.Salary.ToString.PadRight(10)
      );
  finally
    Employees.Free;
  end;
end.
