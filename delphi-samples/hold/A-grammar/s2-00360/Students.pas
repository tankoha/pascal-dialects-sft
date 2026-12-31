unit Students;

interface

type
  TStudent = record
    Name: string;
    Age: Integer;
    Grade: Integer;
    function ToString: string;
  end;

var
  Students: array of TStudent;
  StudentCount: Integer;

implementation

uses
  System.SysUtils, System.Generics.Defaults, System.Generics.Collections;

function TStudent.ToString: string;
begin
  Result := Format('Name: %s, Age: %d, Grade: %d', [
    Name,
    Age,
    Grade
  ]);
end;

function SortByGrade<T>(Arr: TArray<T>; Comparison: TComparer<T>): TArray<T>;
var
  List: TList<T>;
begin
  List := TList<T>.Create;
  try
    List.AddRange(Arr);
    List.Sort(Comparison);
    Result := List.ToArray;
  finally
    List.Free;
  end;
end;

end.
