program Boxes;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TBox<T> = record
    Value: T;
  end;

var
  IntBox: TBox<Integer>;
  StrBox: TBox<String>;
begin
  IntBox.Value := 42;
  StrBox.Value := 'Hello';

  WriteLn('IntBox: ', IntBox.Value);
  WriteLn('StrBox: ', StrBox.Value);
end.
