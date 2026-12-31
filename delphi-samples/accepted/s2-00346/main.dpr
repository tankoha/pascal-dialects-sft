program DecimalToBinary;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  Count, N, I: Integer;
  Binary: string;
begin
  ReadLn(Count);
  for I := 1 to Count do
  begin
    Read(N);
    Binary := '';
    while N > 0 do
    begin
      if (N and 1) = 1 then
        Binary := '1' + Binary
      else
        Binary := '0' + Binary;
      N := N shr 1;
    end;
    if Binary = '' then
      Binary := '0';
    Writeln(Binary);
  end;
end.
