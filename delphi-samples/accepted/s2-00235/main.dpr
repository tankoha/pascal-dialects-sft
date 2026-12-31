program SetOperations;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TIntSet = set of 0..100;

procedure PrintSet(const S: TIntSet);
var
  First: Boolean;
begin
  First := True;
  for var Item in S do
  begin
    if First then
      Write(Item)
    else
      Write(' ', Item);
    First := False;
  end;
  Writeln;
end;

var
  MySet: TIntSet;
begin
  MySet := [];
  MySet := MySet + [10, 20, 30];
  PrintSet(MySet);
end.
