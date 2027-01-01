program SortIntegerList;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  TIntegerList = class
  private
    FList: TList<Integer>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Value: Integer);
    function Count: Integer;
    function GetItem(Index: Integer): Integer;
    procedure Sort;
  end;

{ TIntegerList }

constructor TIntegerList.Create;
begin
  FList := TList<Integer>.Create;
end;

destructor TIntegerList.Destroy;
begin
  FList.Free;
  inherited;
end;

procedure TIntegerList.Add(Value: Integer);
begin
  FList.Add(Value);
end;

function TIntegerList.Count: Integer;
begin
  Result := FList.Count;
end;

function TIntegerList.GetItem(Index: Integer): Integer;
begin
  Result := FList[Index];
end;

procedure TIntegerList.Sort;
var
  Comparer: IComparer<Integer>;
begin
  Comparer := TComparer<Integer>.Construct(
    function(const A, B: Integer): Integer
    begin
      Result := A - B;
    end);
  FList.Sort(Comparer);
end;

var
  List: TIntegerList;
  I: Integer;
begin
  List := TIntegerList.Create;
  try
    List.Add(5);
    List.Add(2);
    List.Add(8);
    List.Add(1);
    List.Add(3);

    Write('Before sorting: ');
    for I := 0 to List.Count - 1 do
    begin
      if I > 0 then
        Write(' ');
      Write(List.GetItem(I));
    end;
    Writeln;

    List.Sort;

    Write('After sorting: ');
    for I := 0 to List.Count - 1 do
    begin
      if I > 0 then
        Write(' ');
      Write(List.GetItem(I));
    end;
    Writeln;
  finally
    List.Free;
  end;
end.
