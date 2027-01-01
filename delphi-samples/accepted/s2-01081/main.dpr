program GenericContainer;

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
    procedure Add(Item: T);
    function Get(Index: Integer): T;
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

procedure TContainer<T>.Add(Item: T);
begin
  FItems.Add(Item);
end;

function TContainer<T>.Get(Index: Integer): T;
begin
  Result := FItems[Index];
end;

var
  IntContainer: TContainer<Integer>;
  StrContainer: TContainer<String>;
  i: Integer;
  s: String;
begin
  IntContainer := TContainer<Integer>.Create;
  try
    IntContainer.Add(10);
    IntContainer.Add(20);
    IntContainer.Add(30);

    for i := 0 to IntContainer.FItems.Count - 1 do
      WriteLn(IntContainer.Get(i));
  finally
    IntContainer.Free;
  end;

  StrContainer := TContainer<String>.Create;
  try
    StrContainer.Add('Hello');
    StrContainer.Add('World');

    for i := 0 to StrContainer.FItems.Count - 1 do
      WriteLn(StrContainer.Get(i));
  finally
    StrContainer.Free;
  end;
end.
