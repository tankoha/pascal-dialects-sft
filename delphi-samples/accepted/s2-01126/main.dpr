program CircleDrawing;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IDrawable = interface
    procedure Draw;
  end;

  ECircleError = class(Exception);

  Circle = record
    Radius: Integer;
    procedure Draw;
  end;

procedure Circle.Draw;
begin
  if Radius < 0 then
    raise ECircleError.CreateFmt('Negative radius: %d', [Radius]);
  WriteLn('Success');
end;

var
  GoodCircle, BadCircle: Circle;
begin
  GoodCircle.Radius := 5;
  try
    GoodCircle.Draw;
  except
    on E: Exception do
      WriteLn('Error: ', E.Message);
  end;

  BadCircle.Radius := -3;
  try
    BadCircle.Draw;
  except
    on E: Exception do
      WriteLn('Error: ', E.Message);
  end;
end.
