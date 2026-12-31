program GenericSorter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TTask = record
    Name: string;
    Priority: Integer;
    function ToString: string;
  end;

  TComparisonFunc<T> = reference to function(const A, B: T): Integer;

  TSorter<T> = class
  public
    procedure Sort(var Arr: array of T; Comparison: TComparisonFunc<T>);
  end;

{ TTask }

function TTask.ToString: string;
begin
  Result := Name + ' (' + Priority.ToString + ')';
end;

{ TSorter<T> }

procedure TSorter<T>.Sort(var Arr: array of T; Comparison: TComparisonFunc<T>);
var
  i, j: Integer;
  Current: T;
  Cmp: Integer;
begin
  for i := 1 to High(Arr) do
  begin
    Current := Arr[i];
    j := i - 1;
    while j >= 0 do
    begin
      Cmp := Comparison(Arr[j], Current);
      if Cmp <= 0 then
        Break;
      Arr[j + 1] := Arr[j];
      Dec(j);
    end;
    Arr[j + 1] := Current;
  end;
end;

var
  Tasks: array of TTask;
  Sorter: TSorter<TTask>;
begin
  SetLength(Tasks, 4);
  Tasks[0] := TTask(Name: 'Paint'; Priority: 3);
  Tasks[1] := TTask(Name: 'Clean'; Priority: 1);
  Tasks[2] := TTask(Name: 'Repair'; Priority: 2);
  Tasks[3] := TTask(Name: 'Build'; Priority: 1);

  Sorter := TSorter<TTask>.Create;
  try
    Sorter.Sort(Tasks,
      function(const A, B: TTask): Integer
      begin
        if A.Priority <> B.Priority then
          Result := A.Priority - B.Priority
        else
          Result := CompareStr(A.Name, B.Name);
      end);

    for var I := 0 to High(Tasks) do
      Writeln(Tasks[I].ToString);
  finally
    Sorter.Free;
  end;
end.
