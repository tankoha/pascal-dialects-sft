program SetIntersection;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Types;

type
  TSetHelper = class
  public
    class function Union<T>(A, B: TList<T>): TList<T>;
    class function Intersection<T>(A, B: TList<T>): TList<T>;
  end;

{ TSetHelper }

class function TSetHelper.Union<T>(A, B: TList<T>): TList<T>;
begin
  Result := TList<T>.Create;
  for var Item in A do
    Result.Add(Item);
  for var Item in B do
    Result.Add(Item);
end;

class function TSetHelper.Intersection<T>(A, B: TList<T>): TList<T>;
begin
  Result := TList<T>.Create;
  for var Item in A do
    if B.Contains(Item) then
      Result.Add(Item);
end;

var
  Set1, Set2: TList<Integer>;
  UnionSet, IntersectionSet: TList<Integer>;
begin
  Set1 := TList<Integer>.Create;
  try
    Set1.Add(1);
    Set1.Add(2);
    Set1.Add(3);

    Set2 := TList<Integer>.Create;
    try
      Set2.Add(3);
      Set2.Add(4);
      Set2.Add(5);

      UnionSet := TSetHelper.Union<Integer>(Set1, Set2);
      try
        if UnionSet.Count > 0 then
        begin
          Write(UnionSet[0]);
          for var i := 1 to UnionSet.Count - 1 do
            Write(' ', UnionSet[i]);
        end;
        Writeln;
      finally
        UnionSet.Free;
      end;

      IntersectionSet := TSetHelper.Intersection<Integer>(Set1, Set2);
      try
        if IntersectionSet.Count > 0 then
        begin
          Write(IntersectionSet[0]);
          for var i := 1 to IntersectionSet.Count - 1 do
            Write(' ', IntersectionSet[i]);
        end;
        Writeln;
      finally
        IntersectionSet.Free;
      end;
    finally
      Set2.Free;
    end;
  finally
    Set1.Free;
  end;
end.
