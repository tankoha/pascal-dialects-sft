program InterfaceSorting;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Generics.Defaults;

type
  IRenderable = interface
  function Render: String;
  end;

  Shape = class(TInterfacedObject, IRenderable)
  public
    function Render: String; virtual;
  end;

  Circle = class(Shape)
  public
    function Render: String; override;
  end;

  Square = class(Shape)
  public
    function Render: String; override;
  end;

{ Shape }

function Shape.Render: String;
begin
  Result := 'Generic shape';
end;

{ Circle }

function Circle.Render: String;
begin
  Result := 'Circle';
end;

{ Square }

function Square.Render: String;
begin
  Result := 'Square';
end;

var
  shapes: TList<IRenderable>;
begin
  shapes := TList<IRenderable>.Create;
  try
    shapes.Add(Circle.Create);
    shapes.Add(Square.Create);
    shapes.Add(Shape.Create);

    // Sort using an anonymous method
    shapes.Sort(
      TComparer<IRenderable>.Construct(
        function(const A, B: IRenderable): Integer
        begin
          Result := CompareStr(A.Render, B.Render);
        end
      )
    );

    for var shape in shapes do
      Writeln(shape.Render);
  finally
    shapes.Free;
  end;
end.
