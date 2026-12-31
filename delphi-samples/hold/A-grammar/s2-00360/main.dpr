program StudentReport;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, Students;

var
  i: Integer;
  Comparer: TComparer<TStudent>;
begin
  SetLength(Students, 3);
  Students[0] := TStudent.Create(3, 'Alice', 20, 85);
  Students[1] := TStudent.Create(3, 'Bob', 21, 90);
  Students[2] := TStudent.Create(3, 'Charlie', 22, 88);

  Comparer := TComparer<TStudent>.Construct(
    function(const A, B: TStudent): Integer
    begin
      Result := B.Grade - A.Grade;
    end
  );

  Students := SortByGrade(Students, Comparer);

  for i := 0 to High(Students) do
    Writeln(Students[i].ToString);
end.
