program InvalidCircle;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IDrawable = interface
    procedure Draw;
  end;

  Circle = record
    Radius: Integer;
    procedure Draw;
  end;

procedure Circle.Draw;
begin
  if Radius <= 0 then
    raise Exception.Create('Invalid radius')
  else
    WriteLn('Circle with radius ', Radius, ' drawn');
end;

var
  C: Circle;
begin
  C.Radius := -5;
  try
    C.Draw;
  except
    on E: Exception do
      WriteLn('Drawing failed: ', E.Message);
  end;
end.
