program TimerDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TTimer = class
  private
    FDuration: Integer;
    FOnTick: TNotifyEvent;
  public
    property Duration: Integer read FDuration write FDuration;
    property OnTick: TNotifyEvent read FOnTick write FOnTick;
    procedure Start;
  end;

procedure TTimer.Start;
var
  I: Integer;
begin
  for I := 1 to FDuration do
  begin
    if Assigned(FOnTick) then
      FOnTick(Self);
    Sleep(1000);
  end;
end;

var
  Timer: TTimer;
begin
  Timer := TTimer.Create;
  try
    Timer.Duration := 5;
    Timer.OnTick := procedure(Sender: TObject)
      begin
        Writeln('Tick!');
      end;
    Timer.Start;
  finally
    Timer.Free;
  end;
end.
