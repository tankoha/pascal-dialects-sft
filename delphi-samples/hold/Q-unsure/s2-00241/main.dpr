program GenericContainerDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Container<T> = class
  private
    FList: TList<T>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(const Item: T);
    function Get(Index: Integer): T;
    function Count: Integer;
  end;

{ Container<T> }

constructor Container<T>.Create;
begin
  FList := TList<T>.Create;
end;

destructor Container<T>.Destroy;
begin
  FList.Free;
  inherited;
end;

procedure Container<T>.Add(const Item: T);
begin
  FList.Add(Item);
end;

function Container<T>.Get(Index: Integer): T;
begin
  Result := FList[Index];
end;

function Container<T>.Count: Integer;
begin
  Result := FList.Count;
end;

var
  container: Container<Integer>;
  i: Integer;
begin
  container := Container<Integer>.Create;
  try
    container.Add(10);
    container.Add(20);
    container.Add(30);
    container.Add(40);
    container.Add(50);

    for i := 0 to container.Count - 1 do
      WriteLn(container.Get(i));
  finally
    container.Free;
  end;
end.
