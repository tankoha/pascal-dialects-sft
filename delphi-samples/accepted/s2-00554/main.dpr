program GradeFilter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  Student = class
  private
    FName: string;
    FGrade: Integer;
  public
    constructor Create(AName: string; AGrade: Integer);
    procedure PrintName;
  end;

  TPrintName = reference to procedure(const S: Student);

{ Student }

constructor Student.Create(AName: string; AGrade: Integer);
begin
  FName := AName;
  FGrade := AGrade;
end;

procedure Student.PrintName;
begin
  WriteLn(FName);
end;

var
  Students: TList<Student>;
  S: Student;
  PrintProc: TPrintName;
begin
  Students := TList<Student>.Create;
  try
    Students.Add(Student.Create('Alice', 90));
    Students.Add(Student.Create('Bob', 75));
    Students.Add(Student.Create('Charlie', 88));
    Students.Add(Student.Create('David', 92));

    PrintProc := procedure(const S: Student)
    begin
      S.PrintName;
    end;

    for var S in Students do
    begin
      if S.FGrade > 85 then
        PrintProc(S);
      S.Free;
    end;

  finally
    Students.Free;
  end;
end.
