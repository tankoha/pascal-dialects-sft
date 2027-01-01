program ListOperations;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  TIntList = TList<Integer>;

var
  List: TIntList;
  UniqueList: TList<Integer>;
  Sum: Integer;
begin
  List := TIntList.Create;
  try
    List.Add(5);
    List.Add(2);
    List.Add(5);
    List.Add(3);
    List.Add(1);

    Writeln('Original list:');
    if List.Count > 0 then
    begin
      Write(List[0]);
      for var i := 1 to List.Count - 1 do
        Write(' ', List[i]);
    end;
    Writeln;

    // Sort in descending order
    List.Sort(TComparer<Integer>.Construct(
      function(const A, B: Integer): Integer
      begin
        Result := B - A;
      end
    ));

    // Remove duplicates
    UniqueList := TList<Integer>.Create;
    try
      for var i := 0 to List.Count - 1 do
      begin
        if (i = 0) or (List[i] <> List[i - 1]) then
          UniqueList.Add(List[i]);
      end;

      Writeln('Modified list (descending, unique):');
      if UniqueList.Count > 0 then
      begin
        Write(UniqueList[0]);
        for var i := 1 to UniqueList.Count - 1 do
          Write(' ', UniqueList[i]);
      end;
      Writeln;

      // Calculate average
      Sum := 0;
      for var i := 0 to UniqueList.Count - 1 do
        Sum := Sum + UniqueList[i];
      Writeln('Average:', Sum div UniqueList.Count);
    finally
      UniqueList.Free;
    end;
  finally
    List.Free;
  end;
end.
