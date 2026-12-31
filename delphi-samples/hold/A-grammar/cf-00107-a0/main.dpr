program TaskSorter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Types;

type
  TTask = record
    Name: string;
    Priority: Integer;
    function ToString: string;
  end;

  TSorter<T> = class
  public
    procedure Sort(var Arr: TArray<T>; Compare: TComparison<T>);
  end;

function TTask.ToString: string;
begin
  Result := Name + ' (' + Priority.ToString + ')';
end;

procedure TSorter<T>.Sort(var Arr: TArray<T>; Compare: TComparison<T>);
var
  I, J: Integer;
  Temp: T;
begin
  for I := 1 to High(Arr) do
  begin
    Temp := Arr[I];
    J := I;
    while (J > 0) and (Compare(Arr[J - 1], Temp) > 0) do
    begin
      Arr[J] := Arr[J - 1];
      Dec(J);
    end;
    Arr[J] := Temp;
  end;
end;

var
  Sorter: TSorter<TTask>;
  Tasks: array of TTask;
  I: Integer;
begin
  SetLength(Tasks, 4);
  Tasks[0] := TTask(Name: 'Paint', Priority: 3);
  Tasks[1] := TTask(Name: 'Clean', Priority: 1);
  Tasks[2] := TTask(Name: 'Repair', Priority: 2);
  Tasks[3] := TTask(Name: 'Build', Priority: 1);

  Sorter := TSorter<TTask>.Create;
  try
    Sorter.Sort(Tasks, TComparer<TTask>.Construct(
      function(const A, B: TTask): Integer
      begin
        if A.Priority <> B.Priority then
          Result := A.Priority - B.Priority
        else
          Result := CompareStr(A.Name, B.Name);
      end
    ));
    for I := 0 to High(Tasks) do
      Writeln(Tasks[I].ToString);
  finally
    Sorter.Free;
  end;
end.
