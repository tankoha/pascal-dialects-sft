program StudentSort;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Generics.Defaults;

type
  TStudent = record
    Name: string;
    Age: Integer;
  end;

type
  TStudentComparer = class(TComparer<TStudent>)
  private
    FCompare: function(const A, B: TStudent): Integer;
  public
    constructor Create(Compare: function(const A, B: TStudent): Integer);
  end;

constructor TStudentComparer.Create(Compare: function(const A, B: TStudent): Integer);
begin
  inherited Create;
  FCompare := Compare;
end;

function TStudentComparer.Compare(const Left, Right: TStudent): Integer;
begin
  Result := FCompare(Left, Right);
end;

procedure SortStudents(List: TList<TStudent>; Compare: function(const A, B: TStudent): Integer);
var
  Comparer: TStudentComparer;
begin
  Comparer := TStudentComparer.Create(Compare);
  try
    List.Sort(Comparer);
  finally
    Comparer.Free;
  end;
end;

var
  Students: TList<TStudent>;
  S: TStudent;
begin
  Students := TList<TStudent>.Create;
  try
    S.Name := 'Alice'; S.Age := 20; Students.Add(S);
    S.Name := 'Bob'; S.Age := 22; Students.Add(S);
    S.Name := 'Charlie'; S.Age := 19; Students.Add(S);

    Writeln('Before sorting:');
    for S in Students do
      Writeln(S.Name, ' ', S.Age);

    Writeln('After sorting by name:');
    SortStudents(Students,
      function(const A, B: TStudent): Integer
      begin
        Result := CompareStr(A.Name, B.Name);
      end);
    for S in Students do
      Writeln(S.Name, ' ', S.Age);

    Writeln('After sorting by age:');
    SortStudents(Students,
      function(const A, B: TStudent): Integer
      begin
        Result := A.Age - B.Age;
      end);
    for S in Students do
      Writeln(S.Name, ' ', S.Age);
  finally
    Students.Free;
  end;
end.
