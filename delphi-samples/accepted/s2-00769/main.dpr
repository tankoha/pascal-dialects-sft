program StudentList;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Student = class
  private
    FName: string;
    FGrade: Integer;
  public
    property Name: string read FName write FName;
    property Grade: Integer read FGrade write FGrade;
  end;

var
  Students: TObjectList<Student>;
  i: Integer;
begin
  Students := TObjectList<Student>.Create;
  try
    Students.Add(Student.Create);
    Students[0].Name := 'Alice';
    Students[0].Grade := 90;

    Students.Add(Student.Create);
    Students[1].Name := 'Bob';
    Students[1].Grade := 85;

    Students.Add(Student.Create);
    Students[2].Name := 'Charlie';
    Students[2].Grade := 92;

    for i := 0 to Students.Count - 1 do
      Writeln('Name: ', Students[i].Name, ', Grade: ', Students[i].Grade);
  finally
    Students.Free;
  end;
end.
