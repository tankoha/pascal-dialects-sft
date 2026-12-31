program ListDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  InvalidIndexException = class(Exception)
  end;

  TList = class
  private
    FItems: array of Integer;
    FCount: Integer;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Item: Integer);
    function GetItem(Index: Integer): Integer;
    procedure Remove(Index: Integer);
  end;

{ InvalidIndexException }

{ TList }

constructor TList.Create;
begin
  SetLength(FItems, 0);
  FCount := 0;
end;

destructor TList.Destroy;
begin
  SetLength(FItems, 0);
  inherited;
end;

procedure TList.Add(Item: Integer);
begin
  SetLength(FItems, FCount + 1);
  FItems[FCount] := Item;
  Inc(FCount);
end;

function TList.GetItem(Index: Integer): Integer;
begin
  if (Index < 0) or (Index >= FCount) then
    raise InvalidIndexException.Create('Index out of bounds');
  Result := FItems[Index];
end;

procedure TList.Remove(Index: Integer);
begin
  if (Index < 0) or (Index >= FCount) then
    raise InvalidIndexException.Create('Index out of bounds');

  Dec(FCount);
  if Index < FCount then
    System.Move(FItems[Index + 1], FItems[Index], (FCount - Index) * SizeOf(Integer));
end;

var
  List: TList;
begin
  List := TList.Create;
  try
    List.Add(10);
    List.Add(20);
    List.Add(30);

    Writeln('Item at index 1: ', List.GetItem(1));
    try
      List.Remove(5);
    except
      on E: InvalidIndexException do
        Writeln('Error: Invalid index');
    end;
  finally
    List.Free;
  end;
end.
