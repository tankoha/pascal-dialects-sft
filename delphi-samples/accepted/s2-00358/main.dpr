program InterfaceDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IDrawable = interface
    procedure Draw;
  end;

  TCircle = class(TInterfacedObject, IDrawable)
  public
    procedure Draw;
  end;

procedure TCircle.Draw;
begin
  WriteLn('Drawing a circle');
end;

var
  Shape: IDrawable;
begin
  Shape := TCircle.Create;
  try
    Shape.Draw;
  finally
    Shape := nil;
  end;
end.
