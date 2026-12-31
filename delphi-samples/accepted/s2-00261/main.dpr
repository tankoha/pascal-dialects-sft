program ContainerDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  Container = class
  public
    procedure AddItem(const Item: string); virtual;
    procedure PrintItems; virtual;
  end;

  ListContainer = class(Container)
  private
    FItems: TList<string>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddItem(const Item: string); override;
    procedure PrintItems; override;
  end;

  StackContainer = class(Container)
  private
    FItems: TList<string>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddItem(const Item: string); override;
    procedure PrintItems; override;
  end;

{ Container }

procedure Container.AddItem(const Item: string);
begin
  // Base implementation does nothing
end;

procedure Container.PrintItems;
begin
  // Base implementation does nothing
end;

{ ListContainer }

constructor ListContainer.Create;
begin
  inherited;
  FItems := TList<string>.Create;
end;

destructor ListContainer.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure ListContainer.AddItem(const Item: string);
begin
  FItems.Add(Item);
end;

procedure ListContainer.PrintItems;
begin
  for var Item in FItems do
    WriteLn(Item);
end;

{ StackContainer }

constructor StackContainer.Create;
begin
  inherited;
  FItems := TList<string>.Create;
end;

destructor StackContainer.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure StackContainer.AddItem(const Item: string);
begin
  FItems.Insert(0, Item); // Insert at the beginning to simulate stack behavior
end;

procedure StackContainer.PrintItems;
begin
  for var Item in FItems do
    WriteLn(Item);
end;

var
  ListCont: ListContainer;
  StackCont: StackContainer;
begin
  ListCont := ListContainer.Create;
  try
    ListCont.AddItem('Apple');
    ListCont.AddItem('Banana');
    ListCont.AddItem('Cherry');
    Writeln('List Container:');
    ListCont.PrintItems;
  finally
    ListCont.Free;
  end;

  StackCont := StackContainer.Create;
  try
    StackCont.AddItem('Red');
    StackCont.AddItem('Green');
    StackCont.AddItem('Blue');
    Writeln('Stack Container:');
    StackCont.PrintItems;
  finally
    StackCont.Free;
  end;
end.
