unit Container;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  TPredicate<T> = reference to function(const Value: T): Boolean;

  TContainer<T> = class
  private
    FItems: TList<T>;
  public
    constructor Create;
    destructor Destroy; override;
    function Add(const Item: T): Integer;
    function Find(const Predicate: TPredicate<T>): T;
  end;

implementation

constructor TContainer<T>.Create;
begin
  inherited;
  FItems := TList<T>.Create;
end;

destructor TContainer<T>.Destroy;
begin
  FItems.Free;
  inherited;
end;

function TContainer<T>.Add(const Item: T): Integer;
begin
  Result := FItems.Add(Item);
end;

function TContainer<T>.Find(const Predicate: TPredicate<T>): T;
var
  I: Integer;
begin
  for I := 0 to FItems.Count - 1 do
  begin
    if Predicate(FItems[I]) then
    begin
      Result := FItems[I];
      Exit;
    end;
  end;
  Result := Default(T);
end;

end.
