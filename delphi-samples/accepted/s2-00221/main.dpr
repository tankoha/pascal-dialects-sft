program StudentGrades;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TStudent = record
    Name: string;
    Score: Integer;
  end;

  TInvalidScoreException = class(Exception);

var
  students: TList<TStudent>;
  student: TStudent;
  total: Integer;
  count: Integer;
begin
  students := TList<TStudent>.Create;
  try
    // 学生データの追加
    student.Name := 'Alice'; student.Score := 85; students.Add(student);
    student.Name := 'Bob'; student.Score := 92; students.Add(student);
    student.Name := 'Charlie'; student.Score := 78; students.Add(student);
    student.Name := 'Dave'; student.Score := 95; students.Add(student);

    // 各学生のデータを表示
    for var i := 0 to students.Count - 1 do
    begin
      student := students[i];
      try
        if (student.Score < 0) or (student.Score > 100) then
          raise TInvalidScoreException.CreateFmt('Invalid score for %s: %d', [student.Name, student.Score]);
        Writeln(student.Name, ': ', student.Score);
        total := total + student.Score;
        Inc(count);
      except
        on E: TInvalidScoreException do
          Writeln('Error: ', E.Message);
      end;
    end;

    // 平均点の計算と表示
    if count > 0 then
      Writeln('Average: ', total div count);
  finally
    students.Free;
  end;
end.
