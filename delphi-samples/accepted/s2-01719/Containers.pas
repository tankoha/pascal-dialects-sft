unit Containers;

interface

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
    function Remove(const Item: T): Boolean;
    function Find(const Item: T): Integer;
    procedure Clear;
  end;

implementation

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

function TContainer<T>.Remove(const Item: T): Boolean;
var
  Index: Integer;
begin
  Result := False;
  Index := Find(Item);
  if Index >= 0 then
  begin
    FItems.Delete(Index);
    Result := True;
  end;
end;

function TContainer<T>.Find(const Item: T): Integer;
begin
  Result := FItems.IndexOf(Item);
end;

procedure TContainer<T>.Clear;
begin
  FItems.Clear;
end;

end.
