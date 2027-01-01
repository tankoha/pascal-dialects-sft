program SetOperations;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TMySet = set of 1..100;

var
  A, B: TMySet;
  Union: TMySet;
  I: Integer;
begin
  A := [1, 2, 3];
  B := [3, 4, 5];

  Union := A + B;
  Writeln('Union of A and B:');
  for I in Union do
    Writeln(I);

  Writeln('Cartesian product of A and B:');
  for I in A do
    for var J in B do
      Writeln('<', I, ', ', J, '>');
end.
