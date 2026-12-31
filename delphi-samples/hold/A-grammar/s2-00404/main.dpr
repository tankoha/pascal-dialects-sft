program ContainerDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TContainer = class
  private
    FItems: TList<Integer>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Item: Integer);
    procedure ForEach(const Action: TIntProc);
  end;

  TIntProc = reference to procedure(Item: Integer);

{ TContainer }

constructor TContainer.Create;
begin
  FItems := TList<Integer>.Create;
end;

destructor TContainer.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure TContainer.Add(Item: Integer);
begin
  FItems.Add(Item);
end;

procedure TContainer.ForEach(const Action: TIntProc);
begin
  for var Item in FItems do
    Action(Item);
end;

var
  Container: TContainer;
begin
  Container := TContainer.Create;
  try
    Container.Add(2);
    Container.Add(3);
    Container.Add(4);

    Container.ForEach(
      procedure(Item: Integer)
      begin
        Writeln(Item * Item);
      end);
  finally
    Container.Free;
  end;
end.
