program GenericPair;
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

  StrPair.First := 'Hello';
  StrPair.Second := 'World';

  Writeln('Integer Pair: ', IntPair.First, ', ', IntPair.Second);
  Writeln('String Pair: ', StrPair.First, ', ', StrPair.Second);
end.
