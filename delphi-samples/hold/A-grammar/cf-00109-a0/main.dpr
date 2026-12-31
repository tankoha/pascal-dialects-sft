program HistoryTest;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  THistory<T> = class
  private
    FCapacity: Integer;
    FItems: TList<T>;
  public
    constructor Create(Capacity: Integer);
    destructor Destroy; override;
    procedure Add(Item: T);
    property Count: Integer read GetCount;
    property Items[Index: Integer]: T read GetItem;
    function Latest: T;
  private
    function GetCount: Integer;
    function GetItem(Index: Integer): T;
  end;

constructor THistory<T>.Create(Capacity: Integer);
begin
  FCapacity := Capacity;
  FItems := TList<T>.Create;
end;

destructor THistory<T>.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure THistory<T>.Add(Item: T);
begin
  if FItems.Count = FCapacity then
    FItems.Delete(0);
  FItems.Add(Item);
end;

function THistory<T>.GetCount: Integer;
begin
  Result := FItems.Count;
end;

function THistory<T>.GetItem(Index: Integer): T;
begin
  Result := FItems[Index];
end;

function THistory<T>.Latest: T;
begin
  Result := FItems[FItems.Count - 1];
end;

var
  History: THistory<Integer>;
  i: Integer;
begin
  History := THistory<Integer>.Create(3);
  try
    History.Add(1);
    History.Add(2);
    History.Add(3);
    History.Add(4);
    History.Add(5);

    WriteLn('Count: ', History.Count);
    WriteLn('Latest: ', History.Latest);
    Write('Items: ');
    for i := 0 to History.Count - 1 do
    begin
      if i > 0 then
        Write(' ');
      Write(History.Items[i]);
    end;
    WriteLn;
  finally
    History.Free;
  end;
end.
