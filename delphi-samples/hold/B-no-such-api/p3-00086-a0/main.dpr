program GenericContainer;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Container<T> = class(TObject)
  private
    FItems: TList<T>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Item: T);
    function Remove(Item: T): Boolean;
    procedure Display;
  end;

  IntContainer = class(Container<Integer>)
  end;

{ Container<T> }

constructor Container<T>.Create;
begin
  inherited Create;
  FItems := TList<T>.Create;
end;

destructor Container<T>.Destroy;
begin
  FItems.Free;
  inherited Destroy;
end;

procedure Container<T>.Add(Item: T);
begin
  FItems.Add(Item);
end;

function Container<T>.Remove(Item: T): Boolean;
var
  Index: Integer;
begin
  Index := FItems.IndexOf(Item);
  if Index >= 0 then
  begin
    FItems.Delete(Index);
    Result := True;
  end
  else
    Result := False;
end;

procedure Container<T>.Display;
var
  Items: TArray<T>;
  Sorted: TArray<T>;
  i: Integer;
begin
  Items := FItems.ToArray;
  Sorted := TArray<T>(Items).Sort;
  for var i := 0 to High(Sorted) do
    WriteLn(Sorted[i]);
end;

{ IntContainer }

procedure IntContainer.Display;
begin
  inherited Display;
end;

var
  Container: IntContainer;
begin
  Container := IntContainer.Create;
  try
    Container.Add(5);
    Container.Add(2);
    Container.Add(8);
    Container.Remove(2);
    Container.Display;
  finally
    Container.Free;
  end;
end.
