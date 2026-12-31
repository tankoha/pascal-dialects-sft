program GenericListOfObjects;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TShape = class
  public
    procedure Print;
  end;

  TCircle = class(TShape)
  end;

  TRectangle = class(TShape)
  end;

procedure TShape.Print;
begin
  WriteLn('Shape');
end;

var
  Shapes: TList<TShape>;
  S: TShape;
begin
  Shapes := TList<TShape>.Create;
  try
    S := TCircle.Create;
    try
      Shapes.Add(S);
    finally
      S.Free;
    end;
    S := TRectangle.Create;
    try
      Shapes.Add(S);
    finally
      S.Free;
    end;

    for S in Shapes do
      S.Print;
  finally
    Shapes.Free;
  end;
end.
