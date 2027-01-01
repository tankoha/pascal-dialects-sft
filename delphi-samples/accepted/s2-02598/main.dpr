program BoxTestProgram;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, BoxTest;

type
  TBoxList = TList<TBox<Integer>>;

var
  IntBox1, IntBox2: TBox<Integer>;
  StrBox1, StrBox2: TBox<String>;
  Boxes: TBoxList;
  i: Integer;
begin
  IntBox1.Value := 10;
  IntBox2.Value := 20;
  StrBox1.Value := 'Hello';
  StrBox2.Value := 'World';

  Writeln('Before swap:');
  Writeln('IntBox1: ', IntBox1.Value);
  Writeln('IntBox2: ', IntBox2.Value);
  Writeln('StrBox1: ', StrBox1.Value);
  Writeln('StrBox2: ', StrBox2.Value);

  IntBox1.Swap(IntBox2);
  StrBox1.Swap(StrBox2);

  Writeln('After swap:');
  Writeln('IntBox1: ', IntBox1.Value);
  Writeln('IntBox2: ', IntBox2.Value);
  Writeln('StrBox1: ', StrBox1.Value);
  Writeln('StrBox2: ', StrBox2.Value);
end.
