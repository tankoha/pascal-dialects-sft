unit Container;

interface

uses
  System.Generics.Collections, System.SysUtils;

type
  TQueue<T> = class
  private
    FItems: TList<T>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Enqueue(const Item: T);
    function Dequeue: T;
  end;

implementation

constructor TQueue<T>.Create;
begin
  FItems := TList<T>.Create;
end;

destructor TQueue<T>.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure TQueue<T>.Enqueue(const Item: T);
begin
  FItems.Add(Item);
end;

function TQueue<T>.Dequeue: T;
begin
  if FItems.Count = 0 then
    raise Exception.Create('Queue is empty');
  Result := FItems[0];
  FItems.Delete(0);
end;

end.
