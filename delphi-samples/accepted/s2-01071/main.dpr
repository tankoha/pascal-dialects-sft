program InterfaceContainer;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  IContainer = interface
    procedure Add(Item: Integer);
    function Count: Integer;
  end;

  TListContainer = class(TInterfacedObject, IContainer)
  private
    FItems: TList<Integer>;
    destructor Destroy; override;
  public
    constructor Create;
    procedure Add(Item: Integer);
    function Count: Integer;
  end;

{ TListContainer }

constructor TListContainer.Create;
begin
  FItems := TList<Integer>.Create;
end;

destructor TListContainer.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure TListContainer.Add(Item: Integer);
begin
  FItems.Add(Item);
end;

function TListContainer.Count: Integer;
begin
  Result := FItems.Count;
end;

var
  Container: IContainer;
begin
  Container := TListContainer.Create;
  try
    Container.Add(1);
    Container.Add(2);
    Container.Add(3);
    Writeln(Container.Count);
  finally
    Container := nil;
  end;
end.
