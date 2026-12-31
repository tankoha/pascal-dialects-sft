program SetDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TIntSet = set of 0..255;

  SetOperations = class
  public
    class function Intersect(A, B: TIntSet): TIntSet;
  end;

{ SetOperations }

class function SetOperations.Intersect(A, B: TIntSet): TIntSet;
var
  ResultSet: TIntSet;
  i: Integer;
begin
  ResultSet := [];
  for i in A do
    if i in B then
      ResultSet := ResultSet + [i];
  Result := ResultSet;
end;

var
  Set1, Set2: TIntSet;
  Intersection: TIntSet;
  i: Integer;
begin
  Set1 := [1, 2, 3, 4, 5];
  Set2 := [3, 4, 5, 6, 7];

  Writeln('Set1:');
  for i in Set1 do
    Writeln(' ', i);
  Writeln('Set2:');
  for i in Set2 do
    Writeln(' ', i);

  Intersection := SetOperations.Intersect(Set1, Set2);
  Writeln('Intersection:');
  for i in Intersection do
    Writeln(' ', i);
end.
