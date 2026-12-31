program TaskSorter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Types, System.Generics.Defaults;

type
  TTask = record
    Name: string;
    Priority: Integer;
    function ToString: string;
  end;

  TSorter<T> = class
  public
    procedure Sort(var Arr: TArray<T>; Compare: IComparer<T>);
  end;

function TTask.ToString: string;
begin
  Result := Name + ' (' + Priority.ToString + ')';
end;

procedure TSorter<T>.Sort(var Arr: TArray<T>; Compare: IComparer<T>);
var
  I, J: Integer;
  Temp: T;
begin
  for I := 1 to High(Arr) do
  begin
    Temp := Arr[I];
    J := I;
    while (J > 0) and (Compare.Compare(Arr[J - 1], Temp) > 0) do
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
  T: TTask;
begin
  SetLength(Tasks, 4);
  T.Name := 'Paint'; T.Priority := 3; Tasks[0] := T;
  T.Name := 'Clean'; T.Priority := 1; Tasks[1] := T;
  T.Name := 'Repair'; T.Priority := 2; Tasks[2] := T;
  T.Name := 'Build'; T.Priority := 1; Tasks[3] := T;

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
