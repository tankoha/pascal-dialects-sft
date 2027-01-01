program ContainerDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  IContainer = interface
    procedure Add(Value: Integer);
    procedure Remove(Value: Integer);
    function Get: TList<Integer>;
  end;

  ENotFound = class(Exception);

  ListContainer = class(TInterfacedObject, IContainer)
  private
    FList: TList<Integer>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Value: Integer);
    procedure Remove(Value: Integer);
    function Get: TList<Integer>;
  end;

{ ListContainer }

constructor ListContainer.Create;
begin
  inherited;
  FList := TList<Integer>.Create;
end;

destructor ListContainer.Destroy;
begin
  FList.Free;
  inherited;
end;

procedure ListContainer.Add(Value: Integer);
begin
  FList.Add(Value);
end;

procedure ListContainer.Remove(Value: Integer);
var
  Index: Integer;
begin
  Index := FList.IndexOf(Value);
  if Index < 0 then
    raise ENotFound.Create('Value not found in container');
  FList.Delete(Index);
end;

function ListContainer.Get: TList<Integer>;
begin
  Result := FList;
end;

procedure PrintList(Container: IContainer);
var
  List: TList<Integer>;
begin
  List := Container.Get;
  if List.Count > 0 then
  begin
    Write(List[0]);
    for var I := 1 to List.Count - 1 do
      Write(' ', List[I]);
  end;
  Writeln;
end;

var
  Container: IContainer;
begin
  Container := ListContainer.Create;
  try
    Container.Add(10);
    Container.Add(20);
    Container.Add(30);
    Writeln('After adding:');
    PrintList(Container);

    try
      Container.Remove(15); // This will raise an exception
    except
      on E: ENotFound do
        Writeln('Exception caught: ', E.Message);
    end;

    Writeln('After failed removal:');
    PrintList(Container);
  finally
    Container := nil;
  end;
end.
