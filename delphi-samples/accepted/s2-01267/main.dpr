program FilterOddNumbers;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TProc = reference to procedure(Value: Integer);

var
  Numbers: set of 1..100;
  Filter: TProc;
begin
  Numbers := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

  Filter := procedure(Value: Integer)
  begin
    if (Value and 1) = 1 then
      Writeln(Value);
  end;

  for var N in Numbers do
    Filter(N);
end.
