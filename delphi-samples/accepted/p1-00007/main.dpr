program SetIntersection;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TIntSet = set of Byte;

function IntersectSets(A, B: TIntSet): TIntSet;
begin
  Result := A * B;
end;

var
  Set1, Set2, ResultSet: TIntSet;
  E: Byte;
begin
  Set1 := [1, 2, 3, 4, 5];
  Set2 := [3, 4, 5, 6, 7];
  ResultSet := IntersectSets(Set1, Set2);
  Writeln('Intersection:');
  for E in ResultSet do
    Writeln(E);
end.
