program RobotMovement;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TDirection = (North, East, South, West);

var
  X, Y: Integer;
  Dir: TDirection;
  Command: Char;

begin
  X := 0; Y := 0; Dir := North;

  while not Eof do
  begin
    ReadLn(Command);
    case Dir of
      North: case Command of
        'F': Inc(Y);
        'L': Dir := West;
        'R': Dir := East;
      end;
      East: case Command of
        'F': Inc(X);
        'L': Dir := North;
        'R': Dir := South;
      end;
      South: case Command of
        'F': Dec(Y);
        'L': Dir := East;
        'R': Dir := West;
      end;
      West: case Command of
        'F': Dec(X);
        'L': Dir := South;
        'R': Dir := North;
      end;
    end;
  end;

  WriteLn('X: ', X);
  WriteLn('Y: ', Y);
end.
