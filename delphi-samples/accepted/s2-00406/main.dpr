program ContainerDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  IContainer = interface
    procedure Add(Item: Integer);
    procedure Remove(Item: Integer);
    function ToString: string;
  end;

  EItemNotFound = class(Exception);

  TListContainer = class(TInterfacedObject, IContainer)
  private
    FList: TList<Integer>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Item: Integer);
    procedure Remove(Item: Integer);
    function ToString: string;
  end;

{ TListContainer }

constructor TListContainer.Create;
begin
  inherited;
  FList := TList<Integer>.Create;
end;

destructor TListContainer.Destroy;
begin
  FList.Free;
  inherited;
end;

procedure TListContainer.Add(Item: Integer);
begin
  FList.Add(Item);
end;

procedure TListContainer.Remove(Item: Integer);
var
  Index: Integer;
begin
  Index := FList.IndexOf(Item);
  if Index < 0 then
    raise EItemNotFound.Create('Item not found in container');
  FList.Delete(Index);
end;

function TListContainer.ToString: string;
var
  S: TStringList;
  I: Integer;
begin
  S := TStringList.Create;
  try
    for I := 0 to FList.Count - 1 do
      S.Add(IntToStr(FList[I]));
    Result := S.CommaText;
  finally
    S.Free;
  end;
end;

var
  Container: IContainer;
begin
  Container := TListContainer.Create;
  try
    Container.Add(10);
    Container.Add(20);
    Container.Add(30);
    Writeln('List after adding:', Container.ToString);

    try
      Container.Remove(20);
    except
      on E: EItemNotFound do
        Writeln('Error: ', E.Message);
    end;

    Writeln('List after removing:', Container.ToString);
  finally
    Container := nil;
  end;
end.
