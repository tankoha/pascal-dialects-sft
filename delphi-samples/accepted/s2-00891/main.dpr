program InterfaceAndAnonymousMethod;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  IDrawable = interface
    procedure Draw;
  end;

  TProc = reference to procedure;

  Circle = class(TInterfacedObject, IDrawable)
  public
    procedure Draw;
  end;

  TAnonymousDrawable = class(TInterfacedObject, IDrawable)
  private
    FProc: TProc;
  public
    constructor Create(AProc: TProc);
    procedure Draw;
  end;

constructor TAnonymousDrawable.Create(AProc: TProc);
begin
  FProc := AProc;
end;

procedure TAnonymousDrawable.Draw;
begin
  FProc();
end;

procedure Circle.Draw;
begin
  WriteLn('Drawing a circle');
end;

var
  drawables: TList<IDrawable>;
  i: Integer;
begin
  drawables := TList<IDrawable>.Create;
  try
    drawables.Add(Circle.Create);
    drawables.Add(TAnonymousDrawable.Create(
      procedure
      begin
        WriteLn('Drawing a square');
      end
    ));

    for i := 0 to drawables.Count - 1 do
      drawables[i].Draw;
  finally
    drawables.Free;
  end;
end.
