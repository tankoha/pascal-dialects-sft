program InterfaceContainer;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  IContainerItem = interface
    function Describe: string;
  end;

  TPrintDesc = reference to procedure(const Item: IContainerItem);

  TContainer = class
  private
    FItems: TList<IContainerItem>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Item: IContainerItem);
    procedure PrintAll;
  end;

  TBook = class(TInterfacedObject, IContainerItem)
  private
    FTitle: string;
  public
    constructor Create(ATitle: string);
    function Describe: string;
  end;

  TMovie = class(TInterfacedObject, IContainerItem)
  private
    FTitle: string;
  public
    constructor Create(ATitle: string);
    function Describe: string;
  end;

{ TContainer }

constructor TContainer.Create;
begin
  FItems := TList<IContainerItem>.Create;
end;

destructor TContainer.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure TContainer.Add(Item: IContainerItem);
begin
  FItems.Add(Item);
end;

procedure TContainer.PrintAll;
var
  PrintDesc: TPrintDesc;
begin
  PrintDesc := procedure(const Item: IContainerItem)
  begin
    WriteLn(Item.Describe);
  end;
  for var Item in FItems do
    PrintDesc(Item);
end;

{ TBook }

constructor TBook.Create(ATitle: string);
begin
  FTitle := ATitle;
end;

function TBook.Describe: string;
begin
  Result := 'Book: ' + FTitle;
end;

{ TMovie }

constructor TMovie.Create(ATitle: string);
begin
  FTitle := ATitle;
end;

function TMovie.Describe: string;
begin
  Result := 'Movie: ' + FTitle;
end;

var
  Container: TContainer;
begin
  Container := TContainer.Create;
  try
    Container.Add(TBook.Create('The Hobbit'));
    Container.Add(TMovie.Create('The Lord of the Rings'));

    Container.PrintAll;
  finally
    Container.Free;
  end;
end.
