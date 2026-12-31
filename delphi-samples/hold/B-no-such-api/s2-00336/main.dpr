program ObjectSearch;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TItem = record
    Id: Integer;
    Name: string;
  end;

  TItemList = class
  private
    FItems: TList<TItem>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(const Item: TItem);
    procedure PrintAll;
    class function Find<T>(const Items: TList<T>; const Value: Integer): Integer;
  end;

{ TItemList }

constructor TItemList.Create;
begin
  FItems := TList<TItem>.Create;
end;

destructor TItemList.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure TItemList.Add(const Item: TItem);
begin
  FItems.Add(Item);
end;

procedure TItemList.PrintAll;
var
  Item: TItem;
begin
  for Item in FItems do
    Writeln('Id: ', Item.Id, ', Name: ', Item.Name);
end;

class function TItemList.Find<T>(const Items: TList<T>; const Value: Integer): Integer;
var
  Index: Integer;
begin
  Result := -1;
  for Index := 0 to Items.Count - 1 do
  begin
    if Items[Index].Id = Value then
    begin
      Result := Index;
      Exit;
    end;
  end;
end;

var
  List: TItemList;
begin
  List := TItemList.Create;
  try
    List.Add(TItem.Create(1, 'First'));
    List.Add(TItem.Create(2, 'Second'));
    List.Add(TItem.Create(3, 'Third'));

    List.PrintAll;
    Writeln('Search for Id 2: ', TItemList.Find<List>(List.FItems, 2));
  finally
    List.Free;
  end;
end.
