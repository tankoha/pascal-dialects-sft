program SetIntersection;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Types;

type
  TSetHelper = class
  public
    class function Union<T>(A, B: TSet<T>): TSet<T>;
    class function Intersection<T>(A, B: TSet<T>): TSet<T>;
  end;

{ TSetHelper }

class function TSetHelper.Union<T>(A, B: TSet<T>): TSet<T>;
begin
  Result := TSet<T>.Create;
  for var Item in A do
    Result.Add(Item);
  for var Item in B do
    Result.Add(Item);
end;

class function TSetHelper.Intersection<T>(A, B: TSet<T>): TSet<T>;
begin
  Result := TSet<T>.Create;
  for var Item in A do
    if B.Contains(Item) then
      Result.Add(Item);
end;

var
  Set1, Set2: TSet<Integer>;
  UnionSet, IntersectionSet: TSet<Integer>;
begin
  Set1 := TSet<Integer>.Create([1, 2, 3]);
  Set2 := TSet<Integer>.Create([3, 4, 5]);
  UnionSet := TSetHelper.Union<Integer>(Set1, Set2);
  try
    for var Item in UnionSet do
      Write(Item, ' ');
    Writeln;
  finally
    UnionSet.Free;
  end;

  IntersectionSet := TSetHelper.Intersection<Integer>(Set1, Set2);
  try
    for var Item in IntersectionSet do
      Write(Item, ' ');
    Writeln;
  finally
    IntersectionSet.Free;
  end;
end.
