program SetOperations;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TIntSet = set of 0..100;

procedure PrintSet(const S: TIntSet);
var
  Value: Integer;
begin
  for var Value in S do
    Write(Value, ' ');
  Writeln;
end;

var
  MySet: TIntSet;
begin
  MySet := [];
  MySet := MySet + [10, 20, 30];
  Writeln('Set contains: ', MySet);
  PrintSet(MySet);
end.
