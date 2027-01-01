program RectangleAreas;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  N, W, H: Integer;
begin
  ReadLn(N);
  while N > 0 do
  begin
    Read(W);
    Read(H);
    Writeln('Area: ', W * H);
    Dec(N);
  end;
end.
