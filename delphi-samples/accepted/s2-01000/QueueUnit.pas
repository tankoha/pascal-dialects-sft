unit QueueUnit;

interface

uses
  System.Generics.Collections, System.SysUtils;

type
  TQueue<T> = class
  private
    FItems: TList<T>;
  public
    constructor Create;
    procedure Enqueue(const Item: T);
    function Dequeue: T;
    function IsEmpty: Boolean;
    destructor Destroy; override;
  end;

implementation

{ TQueue<T> }

constructor TQueue<T>.Create;
begin
  FItems := TList<T>.Create;
end;

procedure TQueue<T>.Enqueue(const Item: T);
begin
  FItems.Add(Item);
end;

function TQueue<T>.Dequeue: T;
begin
  if IsEmpty then
    raise Exception.Create('Queue is empty');
  Result := FItems[FItems.Count - 1];
  FItems.Delete(FItems.Count - 1);
end;

function TQueue<T>.IsEmpty: Boolean;
begin
  Result := FItems.Count = 0;
end;

destructor TQueue<T>.Destroy;
begin
  FItems.Free;
  inherited;
end;

end.
