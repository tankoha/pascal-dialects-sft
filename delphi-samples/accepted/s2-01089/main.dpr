program GenericStringContainer;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TContainer<T> = class
  private
    FItems: TList<T>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(const Item: T);
    function Join(const Delimiter: string): string; virtual;
  end;

  TStringList = class(TContainer<String>)
  public
    function Join(const Delimiter: string): string; override;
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

function TContainer<T>.Join(const Delimiter: string): string;
var
  Arr: array of string;
  I: Integer;
begin
  SetLength(Arr, FItems.Count);
  for I := 0 to FItems.Count - 1 do
    Arr[I] := FItems[I];
  Result := String.Join(Delimiter, Arr);
end;

{ TStringList }

function TStringList.Join(const Delimiter: string): string;
begin
  Result := 'Items: ' + inherited Join(Delimiter);
end;

var
  List: TStringList;
begin
  List := TStringList.Create;
  try
    List.Add('Apple');
    List.Add('Banana');
    List.Add('Cherry');
    Writeln(List.Join(', '));
  finally
    List.Free;
  end;
end.
