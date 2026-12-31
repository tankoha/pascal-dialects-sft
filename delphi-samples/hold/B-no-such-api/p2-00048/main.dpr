program SetContainerDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  TColor = (Red, Green, Blue);

  TSetContainer<T> = class
  private
    FSet: TList<T>;
    function CompareItems(const A, B: T): Integer;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(const Item: T);
    procedure Remove(const Item: T);
    function Contains(const Item: T): Boolean;
    function ToArray: TArray<T>;
  end;

{ TSetContainer<T> }

constructor TSetContainer<T>.Create;
begin
  FSet := TList<T>.Create;
end;

destructor TSetContainer<T>.Destroy;
begin
  FSet.Free;
  inherited;
end;

function TSetContainer<T>.CompareItems(const A, B: T): Integer;
begin
  Result := TComparer<T>.Default.Compare(A, B);
end;

procedure TSetContainer<T>.Add(const Item: T);
begin
  if not Contains(Item) then
    FSet.Add(Item);
end;

procedure TSetContainer<T>.Remove(const Item: T);
begin
  FSet.Remove(FSet.IndexOf(Item));
end;

function TSetContainer<T>.Contains(const Item: T): Boolean;
begin
  Result := FSet.IndexOf(Item) >= 0;
end;

function TSetContainer<T>.ToArray: TArray<T>;
begin
  SetLength(Result, FSet.Count);
  FSet.CopyTo(Result, 0);
end;

var
  Colors: TSetContainer<TColor>;
  ColorArray: TArray<TColor>;
  i: Integer;
begin
  Colors := TSetContainer<TColor>.Create;
  try
    Colors.Add(Red);
    Colors.Add(Green);
    Colors.Add(Blue);
    Colors.Remove(Green);

    ColorArray := Colors.ToArray;
    TArray.Sort<TColor>(ColorArray, TComparer<TColor>.Construct(
      function(const A, B: TColor): Integer
      begin
        Result := Ord(A) - Ord(B);
      end));

    for i := Low(ColorArray) to High(ColorArray) do
      Writeln(TColor.ToString(ColorArray[i]));
  finally
    Colors.Free;
  end;
end.
