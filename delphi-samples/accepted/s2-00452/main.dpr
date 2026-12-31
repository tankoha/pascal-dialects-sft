program CounterDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TProc = reference to procedure;
  Counter = class
  public
    procedure Count(Callback: TProc);
  end;

procedure Counter.Count(Callback: TProc);
var
  i: Integer;
begin
  for i := 0 to 9 do
    Callback();
end;

var
  C: Counter;
  CountValue: Integer;
begin
  C := Counter.Create;
  try
    CountValue := 0;
    C.Count(
      procedure
      begin
        Inc(CountValue);
      end);
    Writeln(CountValue);
  finally
    C.Free;
  end;
end.
