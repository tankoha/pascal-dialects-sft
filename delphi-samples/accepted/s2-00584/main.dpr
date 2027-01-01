program TimerDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TCallbackProc = reference to procedure;

  Timer = class
  public
    procedure Start(Callback: TCallbackProc; DelayMS: Integer);
  end;

{ Timer }

procedure Timer.Start(Callback: TCallbackProc; DelayMS: Integer);
begin
  Writeln('Timer started');
  Sleep(DelayMS);
  Callback();
  Writeln('Callback executed');
end;

var
  T: Timer;
begin
  T := Timer.Create;
  try
    T.Start(
      procedure
      begin
        // Callback logic (empty in this example)
      end,
      1000
    );
  finally
    T.Free;
  end;
end.
