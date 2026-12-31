program BagDemo;
{$APPTYPE CONSOLE}
uses
  System.SysUtils, System.Generics.Collections;

type
  TColor = (clRed, clGreen, clBlue, clWhite);
  TColors = set of TColor;

  TBag<T> = class
  private
    FItems: TList<T>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(const Item: T);
    function Count: Integer;
    function Get(Index: Integer): T;
  end;

constructor TBag<T>.Create;
begin
  inherited Create;
  FItems := TList<T>.Create;
end;

destructor TBag<T>.Destroy;
begin
  FItems.Free;
  inherited Destroy;
end;

procedure TBag<T>.Add(const Item: T);
begin
  FItems.Add(Item);
end;

function TBag<T>.Count: Integer;
begin
  Result := FItems.Count;
end;

function TBag<T>.Get(Index: Integer): T;
begin
  Result := FItems[Index];
end;

var
  Bag: TBag<TColor>;
  countDifferent: Integer;
begin
  Bag := TBag<TColor>.Create;
  try
    Bag.Add(clBlue);
    Bag.Add(clRed);
    Bag.Add(clBlue);
    Bag.Add(clGreen);

    var different: TColors;
    for var i := 0 to Bag.Count - 1 do
      different := different + [Bag.Get(i)];

    WriteLn('Items: ', Bag.Count);
    countDifferent := 0;
    for var c: TColor in different do
      Inc(countDifferent);
    WriteLn('Different: ', countDifferent);
    if clWhite in different then
      WriteLn('White found')
    else
      WriteLn('White missing');
  finally
    Bag.Free;
  end;
end.
