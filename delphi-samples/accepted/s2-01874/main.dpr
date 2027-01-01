program StackDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  Stack<T> = class
  private
    FItems: TList<T>;
    function GetCount: Integer;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddLast(Item: T);
    function RemoveLast: T;
    function RemoveFirst: T;
    property Count: Integer read GetCount;
  end;

{ Stack<T> }

constructor Stack<T>.Create;
begin
  FItems := TList<T>.Create;
end;

destructor Stack<T>.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure Stack<T>.AddLast(Item: T);
begin
  FItems.Add(Item);
end;

function Stack<T>.RemoveLast: T;
begin
  Result := FItems.Last;
  FItems.Delete(FItems.Count - 1);
end;

function Stack<T>.RemoveFirst: T;
begin
  Result := FItems[0];
  FItems.Delete(0);
end;

function Stack<T>.GetCount: Integer;
begin
  Result := FItems.Count;
end;

var
  S: Stack<Integer>;
begin
  S := Stack<Integer>.Create;
  try
    S.AddLast(1);
    S.AddLast(2);
    S.AddLast(3);

    while S.Count > 0 do
      Writeln(S.RemoveFirst);
  finally
    S.Free;
  end;
end.
