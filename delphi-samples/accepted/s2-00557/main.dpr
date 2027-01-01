program GenericExceptionDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TItem = record
    Name: string;
    Value: Integer;
  end;

  TItemList = class
    private
      FItems: TList<TItem>;
    public
      constructor Create;
      destructor Destroy; override;
      procedure AddItem(Item: TItem);
      function FindByName(Name: string): TItem;
      function FindByValue(Value: Integer): TItem;
  end;

constructor TItemList.Create;
begin
  FItems := TList<TItem>.Create;
end;

destructor TItemList.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure TItemList.AddItem(Item: TItem);
begin
  FItems.Add(Item);
end;

function TItemList.FindByName(Name: string): TItem;
var
  I: Integer;
begin
  for I := 0 to FItems.Count - 1 do
    if FItems[I].Name = Name then
      Exit(FItems[I]);
  raise Exception.Create('Item not found');
end;

function TItemList.FindByValue(Value: Integer): TItem;
var
  I: Integer;
begin
  for I := 0 to FItems.Count - 1 do
    if FItems[I].Value = Value then
      Exit(FItems[I]);
  raise Exception.Create('Item not found');
end;

var
  List: TItemList;
  Item: TItem;
begin
  List := TItemList.Create;
  try
    Item.Name := 'Apple'; Item.Value := 10; List.AddItem(Item);
    Item.Name := 'Banana'; Item.Value := 20; List.AddItem(Item);
    Item.Name := 'Cherry'; Item.Value := 30; List.AddItem(Item);

    try
      Item := List.FindByName('Banana');
      WriteLn(Item.Name, ' (', Item.Value, ')');
    except
      on E: Exception do
        WriteLn('Error: ', E.Message);
    end;

    try
      Item := List.FindByValue(30);
      WriteLn(Item.Name, ' (', Item.Value, ')');
    except
      on E: Exception do
        WriteLn('Error: ', E.Message);
    end;

    try
      Item := List.FindByName('Orange');
      WriteLn(Item.Name, ' (', Item.Value, ')');
    except
      on E: Exception do
        WriteLn('Error: ', E.Message);
    end;
  finally
    List.Free;
  end;
end.
