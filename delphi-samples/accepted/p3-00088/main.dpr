program ExamGrades;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

function GetGrade(mark: Integer): string;
begin
  if mark >= 90 then Result := 'A'
  else if mark >= 80 then Result := 'B'
  else if mark >= 70 then Result := 'C'
  else if mark >= 60 then Result := 'D'
  else Result := 'F';
end;

var
  Marks: TList<Integer>;
  S: string;
  Mark: Integer;
begin
  Marks := TList<Integer>.Create;
  try
    while not Eof do
    begin
      ReadLn(S);
      if TryStrToInt(S, Mark) then
        Marks.Add(Mark)
      else
        Writeln('Invalid mark');
    end;

    for var Mark in Marks do
      Writeln(Mark, ': ', GetGrade(Mark));
  finally
    Marks.Free;
  end;
end.
