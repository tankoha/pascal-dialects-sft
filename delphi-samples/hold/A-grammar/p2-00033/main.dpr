program GenericContainer;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TContainer<T> = class
  private
    FItems: TList<T>;
  protected
    function ToString: string; virtual;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(const Item: T);
    function Count: Integer;
  end;

  TStringList = class(TContainer<string>)
  end;

  TIntList = class(TContainer<Integer>)
  end;

{ TContainer<T> }

constructor TContainer<T>.Create;
begin
  FItems := TList<T>.Create;
end;

destructor TContainer<T>.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure TContainer<T>.Add(const Item: T);
begin
  FItems.Add(Item);
end;

function TContainer<T>.Count: Integer;
begin
  Result := FItems.Count;
end;

function TContainer<T>.ToString: string;
begin
  Result := '[';
  for var i := 0 to Count - 1 do
  begin
    if i > 0 then Result := Result + ', ';
    Result := Result + FItems[i];
  end;
  Result := Result + ']';
end;

{ TStringList }

{ TIntList }

var
  stringList: TStringList;
  intList: TIntList;
begin
  stringList := TStringList.Create;
  try
    stringList.Add('A');
    stringList.Add('B');
    stringList.Add('C');
    Writeln(stringList.ToString);
  finally
    stringList.Free;
  end;

  intList := TIntList.Create;
  try
    intList.Add(1);
    intList.Add(2);
    intList.Add(3);
    Writeln(intList.ToString);
  finally
    intList.Free;
  end;
end.
