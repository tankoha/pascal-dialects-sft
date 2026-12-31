program SetOperationsDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  SetOperations<T> = class
  public
    class function Union(Set1, Set2: TList<T>): TList<T>;
    class function Intersection(Set1, Set2: TList<T>): TList<T>;
    class function Difference(Set1, Set2: TList<T>): TList<T>;
  end;

{ SetOperations<T> }

class function SetOperations<T>.Union(Set1, Set2: TList<T>): TList<T>;
var
  ResultSet: TList<T>;
  i: Integer;
  Found: Boolean;
begin
  ResultSet := TList<T>.Create;
  try
    for i := 0 to Set1.Count - 1 do
    begin
      Found := False;
      for var j := 0 to ResultSet.Count - 1 do
        if TComparer<T>.Default.Compare(Set1[i], ResultSet[j]) = 0 then
        begin
          Found := True;
          Break;
        end;
      if not Found then
        ResultSet.Add(Set1[i]);
    end;
    for i := 0 to Set2.Count - 1 do
    begin
      Found := False;
      for var j := 0 to ResultSet.Count - 1 do
        if TComparer<T>.Default.Compare(Set2[i], ResultSet[j]) = 0 then
        begin
          Found := True;
          Break;
        end;
      if not Found then
        ResultSet.Add(Set2[i]);
    end;
    Result := ResultSet;
  except
    ResultSet.Free;
    raise;
  end;
end;

class function SetOperations<T>.Intersection(Set1, Set2: TList<T>): TList<T>;
var
  ResultSet: TList<T>;
  i, j: Integer;
begin
  ResultSet := TList<T>.Create;
  try
    for i := 0 to Set1.Count - 1 do
    begin
      for j := 0 to Set2.Count - 1 do
        if TComparer<T>.Default.Compare(Set1[i], Set2[j]) = 0 then
        begin
          ResultSet.Add(Set1[i]);
          Break;
        end;
    end;
    Result := ResultSet;
  except
    ResultSet.Free;
    raise;
  end;
end;

class function SetOperations<T>.Difference(Set1, Set2: TList<T>): TList<T>;
var
  ResultSet: TList<T>;
  i, j: Integer;
  Found: Boolean;
begin
  ResultSet := TList<T>.Create;
  try
    for i := 0 to Set1.Count - 1 do
    begin
      Found := False;
      for j := 0 to Set2.Count - 1 do
        if TComparer<T>.Default.Compare(Set1[i], Set2[j]) = 0 then
        begin
          Found := True;
          Break;
        end;
      if not Found then
        ResultSet.Add(Set1[i]);
    end;
    Result := ResultSet;
  except
    ResultSet.Free;
    raise;
  end;
end;

var
  Set1, Set2, UnionSet, IntersectionSet, DifferenceSet: TList<Integer>;
begin
  Set1 := TList<Integer>.Create;
  Set2 := TList<Integer>.Create;
  try
    Set1.Add(1);
    Set1.Add(2);
    Set1.Add(3);
    Set1.Add(4);

    Set2.Add(3);
    Set2.Add(4);
    Set2.Add(5);
    Set2.Add(6);

    UnionSet := SetOperations<Integer>.Union(Set1, Set2);
    try
      Writeln('Union:');
      for var i := 0 to UnionSet.Count - 1 do
      begin
        if i > 0 then
          Write(' ');
        Write(UnionSet[i]);
      end;
      Writeln;
    finally
      UnionSet.Free;
    end;

    IntersectionSet := SetOperations<Integer>.Intersection(Set1, Set2);
    try
      Writeln('Intersection:');
      for var i := 0 to IntersectionSet.Count - 1 do
      begin
        if i > 0 then
          Write(' ');
        Write(IntersectionSet[i]);
      end;
      Writeln;
    finally
      IntersectionSet.Free;
    end;

    DifferenceSet := SetOperations<Integer>.Difference(Set1, Set2);
    try
      Writeln('Difference:');
      for var i := 0 to DifferenceSet.Count - 1 do
      begin
        if i > 0 then
          Write(' ');
        Write(DifferenceSet[i]);
      end;
      Writeln;
    finally
      DifferenceSet.Free;
    end;
  finally
    Set1.Free;
    Set2.Free;
  end;
end.
