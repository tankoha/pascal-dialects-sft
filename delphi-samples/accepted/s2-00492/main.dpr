program GCDAndLCM;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math;

var
  N, A, B, GCD, LCM: Integer;
  Code: Integer;
begin
  A := 0;
  while not Eof do
  begin
    {$I-}
    ReadLn(N);
    {$I+}
    Code := IOResult;
    if Code <> 0 then
    begin
      Writeln('Error: invalid input');
      Exit;
    end;

    if A <> 0 then
    begin
      GCD := 0;
      B := A;
      while B <> 0 do
      begin
        GCD := B;
        B := A mod B;
        A := GCD;
      end;
      GCD := A;
      LCM := A * N div GCD;
      Writeln('GCD(', A, ', ', N, ') = ', GCD);
      Writeln('LCM(', A, ', ', N, ') = ', LCM);
    end;
    A := N;
  end;
end.
