unit ContainerUnit;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  TProc<T> = reference to procedure(const Item: T);
  TContainer<T> = class
  private
    FItems: TList<T>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Item: T);
    procedure Process(Proc: TProc<T>);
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

procedure TContainer<T>.Add(Item: T);
begin
  FItems.Add(Item);
end;

procedure TContainer<T>.Process(Proc: TProc<T>);
var
  Item: T;
begin
  for Item in FItems do
    Proc(Item);
end;

end.
