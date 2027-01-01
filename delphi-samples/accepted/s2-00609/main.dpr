program DigitSum;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

var
  Input: string;
  Sum: Integer;
  C: Char;
begin
  Input := '123456';
  try
    for var I := 1 to Input.Length do
    begin
      C := Input[I];
      if not (C in ['0'..'9']) then
        raise Exception.Create('Invalid input');
    end;
    Sum := 0;
    for var I := 1 to Input.Length do
      Sum := Sum + (Ord(Input[I]) - Ord('0'));
    Writeln(Sum);
  except
    on E: Exception do
    begin
      Writeln('Invalid input');
      Halt(1);
    end;
  end;
end.
