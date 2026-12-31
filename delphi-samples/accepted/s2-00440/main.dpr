program TestBubbleSort;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, BubbleSortUnit;

var
  Arr: array of Integer;
  Sorter: TBubbleSort;
  I: Integer;
begin
  SetLength(Arr, 5);
  Arr[0] := 5; Arr[1] := 2; Arr[2] := 9; Arr[3] := 1; Arr[4] := 5;
  Sorter := TBubbleSort.Create;
  try
    // Ascending
    Sorter.Sort(Arr, function(const A, B: Integer): Integer begin Result := A - B; end);
    for I := 0 to Length(Arr) - 1 do
    begin
      if I > 0 then Write(' ');
      Write(Arr[I]);
    end;
    Writeln;

    // Descending
    Sorter.Sort(Arr, function(const A, B: Integer): Integer begin Result := B - A; end);
    for I := 0 to Length(Arr) - 1 do
    begin
      if I > 0 then Write(' ');
      Write(Arr[I]);
    end;
    Writeln;
  finally
    Sorter.Free;
  end;
end.
