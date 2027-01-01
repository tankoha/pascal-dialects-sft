program RobotSimulator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  X, Y: Integer;
  Line: string;
  Parts: TArray<string>;
  Command: string;
  StepsStr: string;
  Steps: Integer;
  Valid: Boolean;
begin
  X := 0;
  Y := 0;

  while not Eof do
  begin
    ReadLn(Line);
    Parts := Line.Split([' ']);
    if Length(Parts) < 2 then
      Continue;

    Command := Parts[0];
    StepsStr := Parts[1];
    Valid := TryStrToInt(StepsStr, Steps);
    if not Valid then
    begin
      Writeln('Error: Invalid step count "' + StepsStr + '"');
      Continue;
    end;

    if Command = 'N' then
      Y := Y + Steps
    else if Command = 'S' then
      Y := Y - Steps
    else if Command = 'E' then
      X := X + Steps
    else if Command = 'W' then
      X := X - Steps
    else
      Writeln('Error: Unknown command "' + Command + '"');
  end;

  Writeln('Final position: (', X, ', ', Y, ')');
end.
