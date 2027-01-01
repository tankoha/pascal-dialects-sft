program StudentRecords;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TStudent = record
    Name: string;
    Age: Integer;
    Grades: array[1..3] of Integer;
  end;

var
  Students: TList<TStudent>;
  S: TStudent;
begin
  Students := TList<TStudent>.Create;
  try
    S.Name := 'Alice'; S.Age := 20; S.Grades[1] := 85; S.Grades[2] := 90; S.Grades[3] := 88; Students.Add(S);
    S.Name := 'Bob'; S.Age := 21; S.Grades[1] := 78; S.Grades[2] := 82; S.Grades[3] := 85; Students.Add(S);
    S.Name := 'Charlie'; S.Age := 19; S.Grades[1] := 92; S.Grades[2] := 88; S.Grades[3] := 90; Students.Add(S);

    Writeln('Name    Age  Grade 1  Grade 2  Grade 3');
    Writeln('--------------------------------------');
    for S in Students do
      Writeln(S.Name, '  ', S.Age, '  ', S.Grades[1], '  ', S.Grades[2], '  ', S.Grades[3]);
  finally
    Students.Free;
  end;
end.
