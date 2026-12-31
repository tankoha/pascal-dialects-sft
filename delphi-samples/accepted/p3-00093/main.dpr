program StringContainers;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  StringContainer = class
  public
    procedure Add(const Value: string); virtual;
    procedure Display; virtual;
  end;

  ListContainer = class(StringContainer)
  private
    FItems: TList<string>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(const Value: string); override;
    procedure Display; override;
  end;

  StackContainer = class(StringContainer)
  private
    FItems: TStack<string>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(const Value: string); override;
    procedure Display; override;
  end;

{ StringContainer }

procedure StringContainer.Add(const Value: string);
begin
  // Base implementation does nothing
end;

procedure StringContainer.Display;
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

procedure ListContainer.Add(const Value: string);
begin
  FItems.Add(Value);
end;

procedure ListContainer.Display;
begin
  for var Item in FItems do
    Writeln(Item);
end;

{ StackContainer }

constructor StackContainer.Create;
begin
  inherited;
  FItems := TStack<string>.Create;
end;

destructor StackContainer.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure StackContainer.Add(const Value: string);
begin
  FItems.Push(Value);
end;

procedure StackContainer.Display;
begin
  while FItems.Count > 0 do
    Writeln(FItems.Pop);
end;

var
  ListCont: ListContainer;
  StackCont: StackContainer;
begin
  ListCont := ListContainer.Create;
  try
    ListCont.Add('First');
    ListCont.Add('Second');
    ListCont.Add('Third');
    Writeln('List Container:');
    ListCont.Display;
  finally
    ListCont.Free;
  end;

  StackCont := StackContainer.Create;
  try
    StackCont.Add('First');
    StackCont.Add('Second');
    StackCont.Add('Third');
    Writeln('Stack Container:');
    StackCont.Display;
  finally
    StackCont.Free;
  end;
end.
