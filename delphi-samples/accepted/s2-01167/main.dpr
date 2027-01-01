program ContainerDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  IContainer = interface
    function GetCount: Integer;
    procedure Add(Value: Integer);
    property Count: Integer read GetCount;
  end;

  TListContainer = class(TInterfacedObject, IContainer)
  private
    FList: TList<Integer>;
    function GetCount: Integer;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Value: Integer);
  end;

{ TListContainer }

constructor TListContainer.Create;
begin
  FList := TList<Integer>.Create;
end;

destructor TListContainer.Destroy;
begin
  FList.Free;
  inherited;
end;

procedure TListContainer.Add(Value: Integer);
begin
  FList.Add(Value);
end;

function TListContainer.GetCount: Integer;
begin
  Result := FList.Count;
end;

var
  container: IContainer;
begin
  container := TListContainer.Create;
  try
    container.Add(10);
    Writeln('Count: ', container.Count);
    container.Add(20);
    Writeln('Count: ', container.Count);
    container.Add(30);
    Writeln('Count: ', container.Count);
  finally
    container := nil;
  end;
end.
