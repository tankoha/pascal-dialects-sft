{$mode objfpc}{$H+}
{ T30 ITa: a real concurrent program (two TThread workers, joined before
  the output): the same output on every run. }
program StableObjfpc;
uses {$ifdef unix}cthreads,{$endif} Classes;
type
  TSum = class(TThread)
  public
    Lo, Hi, Sum: Integer;
    procedure Execute; override;
  end;

procedure TSum.Execute;
var
  I: Integer;
begin
  Sum := 0;
  for I := Lo to Hi do
    Sum := Sum + I;
end;

var
  A, B: TSum;
begin
  A := TSum.Create(True);
  B := TSum.Create(True);
  try
    A.Lo := 1; A.Hi := 50;
    B.Lo := 51; B.Hi := 100;
    A.Start; B.Start;
    A.WaitFor; B.WaitFor;
    WriteLn('sum ', A.Sum + B.Sum);
  finally
    A.Free; B.Free;
  end;
end.
