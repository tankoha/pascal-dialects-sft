program GenericPairs;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TPair<T> = record
    First, Second: T;
  end;

var
  IntPair: TPair<Integer>;
  StrPair: TPair<string>;
begin
  IntPair.First := 42;
  IntPair.Second := 100;
  Writeln('First: ', IntPair.First, ', Second: ', IntPair.Second);

  StrPair.First := 'Hello';
  StrPair.Second := 'World';
  Writeln('First: ', StrPair.First, ', Second: ', StrPair.Second);
end.
