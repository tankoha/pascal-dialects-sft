program ExamGrades;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TExam = class
    Marks: array of Integer;
    Grades: array of string;
  end;

var
  N, I: Integer;
  Mark: Integer;
  Exam: TExam;
begin
  ReadLn(N);
  Exam := TExam.Create;
  try
    SetLength(Exam.Marks, N);
    for I := 0 to N - 1 do
      Read(Exam.Marks[I]);
    SetLength(Exam.Grades, N);
    for I := 0 to N - 1 do
      if Exam.Marks[I] >= 90 then
        Exam.Grades[I] := 'A'
      else if Exam.Marks[I] >= 80 then
        Exam.Grades[I] := 'B'
      else if Exam.Marks[I] >= 70 then
        Exam.Grades[I] := 'C'
      else if Exam.Marks[I] >= 60 then
        Exam.Grades[I] := 'D'
      else
        Exam.Grades[I] := 'F';
    for I := 0 to N - 1 do
      WriteLn('Student ', I + 1, ': ', Exam.Grades[I]);
  finally
    Exam.Free;
  end;
end.
