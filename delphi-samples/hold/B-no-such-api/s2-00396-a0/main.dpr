program SetDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TIntSet = set of 0..255;

  SetOperations = class
  public
    class function Intersect<T>(A, B: TSet<T>): TSet<T>;
  end;

{ SetOperations }

class function SetOperations.Intersect<T>(A, B: TSet<T>): TSet<T>;
var
  ResultSet: TSet<T>;
  i: T;
begin
  ResultSet := TSet<T>.Create;
  for i in A do
    if i in B then
      ResultSet.Add(i);
  Result := ResultSet;
end;

var
  Set1, Set2: TIntSet;
  Intersection: TSet<Integer>;
begin
  Set1 := [1, 2, 3, 4, 5];
  Set2 := [3, 4, 5, 6, 7];

  Writeln('Set1: ', Set1);
  Writeln('Set2: ', Set2);

  Intersection := SetOperations.Intersect<Integer>(Set1, Set2) as TSet<Integer>;
  Writeln('Intersection: ', Intersection);
end.
