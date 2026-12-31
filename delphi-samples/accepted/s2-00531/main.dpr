program ContainerDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TFilterFunc<T> = reference to function(V: T): Boolean;

  IContainer<T> = interface
    procedure Add(Item: T; Condition: TFilterFunc<T>);
    function GetItems: TList<T>;
  end;

  Container<T> = class(TInterfacedObject, IContainer<T>)
  private
    FItems: TList<T>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Item: T; Condition: TFilterFunc<T>);
    function GetItems: TList<T>;
  end;

{ Container<T> }

constructor Container<T>.Create;
begin
  FItems := TList<T>.Create;
end;

destructor Container<T>.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure Container<T>.Add(Item: T; Condition: TFilterFunc<T>);
begin
  if Condition(Item) then
    FItems.Add(Item);
end;

function Container<T>.GetItems: TList<T>;
begin
  Result := FItems;
end;

var
  container: IContainer<Integer>;
  items: TList<Integer>;
  i: Integer;
begin
  container := Container<Integer>.Create;
  try
    container.Add(1, function(V: Integer): Boolean
      begin
        Result := V > 0;
      end);
    container.Add(2, function(V: Integer): Boolean
      begin
        Result := V > 0;
      end);
    container.Add(-3, function(V: Integer): Boolean
      begin
        Result := V > 0;
      end);

    items := container.GetItems;
    for i := 0 to items.Count - 1 do
      Writeln(items[i]);
  finally
    container := nil;
  end;
end.
