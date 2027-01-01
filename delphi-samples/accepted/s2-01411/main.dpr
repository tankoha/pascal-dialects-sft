program ExamGrades;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo;

type
  TGrade = (A, B, C, D, F);

var
  Mark: Integer;
  Highest: Integer;
  Grade: TGrade;
begin
  Highest := -1;
  while not Eof do
  begin
    ReadLn(Mark);
    if Mark > Highest then
      Highest := Mark;
  end;

  if Highest = -1 then
    Writeln('No marks entered')
  else
  begin
    if Highest >= 90 then
      Grade := A
    else if Highest >= 80 then
      Grade := B
    else if Highest >= 70 then
      Grade := C
    else if Highest >= 60 then
      Grade := D
    else
      Grade := F;

    Writeln(GetEnumName(TypeInfo(TGrade), Ord(Grade)));
  end;
end.
