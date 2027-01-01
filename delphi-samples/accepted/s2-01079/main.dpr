program BoxTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, BoxUnit;

var
  IntBox1, IntBox2: TBox<Integer>;
  StrBox1, StrBox2: TBox<string>;
begin
  IntBox1.Value := 10;
  IntBox2.Value := 20;
  Writeln('Before swap: ', IntBox1.Value, ' ', IntBox2.Value);

  TBox<Integer>.Swap(IntBox1, IntBox2);
  Writeln('After swap: ', IntBox1.Value, ' ', IntBox2.Value);

  StrBox1.Value := 'Hello';
  StrBox2.Value := 'World';
  Writeln('Before swap: ', StrBox1.Value, ' ', StrBox2.Value);

  TBox<string>.Swap(StrBox1, StrBox2);
  Writeln('After swap: ', StrBox1.Value, ' ', StrBox2.Value);
end.
