program InterfaceWithException;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IDrawable = interface
    procedure Draw(Radius: Integer);
  end;

  EDrawException = class(Exception);

  Circle = class(TInterfacedObject, IDrawable)
  public
    procedure Draw(Radius: Integer);
  end;

procedure Circle.Draw(Radius: Integer);
begin
  if Radius < 0 then
    raise EDrawException.Create('Negative radius')
  else
    WriteLn('Circle drawn');
end;

var
  CircleObj: IDrawable;
begin
  CircleObj := Circle.Create;
  try
    try
      CircleObj.Draw(5); // Valid radius
    except
      on E: EDrawException do
        WriteLn('Error: Circle not drawn');
    end;
  finally
    CircleObj := nil;
  end;
end.
