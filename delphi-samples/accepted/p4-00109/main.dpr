program IntCollectionSum;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TIntCollection = class
  private
    FItems: TList<Integer>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Item: Integer);
    function Sum: Integer;
  end;

{ TIntCollection }

constructor TIntCollection.Create;
begin
  FItems := TList<Integer>.Create;
end;

destructor TIntCollection.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure TIntCollection.Add(Item: Integer);
begin
  FItems.Add(Item);
end;

function TIntCollection.Sum: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to FItems.Count - 1 do
    Result := Result + FItems[I];
end;

var
  Collection: TIntCollection;
begin
  Collection := TIntCollection.Create;
  try
    Collection.Add(5);
    Collection.Add(10);
    Collection.Add(15);
    WriteLn(Collection.Sum);
  finally
    Collection.Free;
  end;
end.
