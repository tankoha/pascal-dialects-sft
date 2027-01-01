program StackDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Container = class
  public
    procedure AddItem(Item: string); virtual;
  end;

  Stack = class(Container)
  private
    FItems: TList<string>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddItem(Item: string); override;
    function GetItems: TList<string>;
  end;

procedure Container.AddItem(Item: string);
begin
  // Base implementation does nothing
end;

constructor Stack.Create;
begin
  inherited;
  FItems := TList<string>.Create;
end;

destructor Stack.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure Stack.AddItem(Item: string);
begin
  FItems.Add(Item);
end;

function Stack.GetItems: TList<string>;
begin
  Result := FItems;
end;

var
  S: Stack;
begin
  S := Stack.Create;
  try
    S.AddItem('First');
    S.AddItem('Second');
    S.AddItem('Third');

    for var i := S.GetItems.Count - 1 downto 0 do
      Writeln(S.GetItems[i]);
  finally
    S.Free;
  end;
end.
