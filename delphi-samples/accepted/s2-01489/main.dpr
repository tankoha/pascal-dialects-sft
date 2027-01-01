program GenericContainerDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TToString<T> = reference to function(const V: T): string;
  TContainer<T> = class
  private
    FItems: TList<T>;
  public
    constructor Create(ToString: TToString<T>);
    destructor Destroy; override;
    procedure Add(Item: T);
    procedure Remove(Item: T);
    procedure Print(ToString: TToString<T>);
  end;

{ TContainer<T> }

constructor TContainer<T>.Create(ToString: TToString<T>);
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

procedure TContainer<T>.Remove(Item: T);
begin
  if FItems.Contains(Item) then
    FItems.Remove(Item);
end;

procedure TContainer<T>.Print(ToString: TToString<T>);
var
  Item: T;
begin
  WriteLn('Container contents:');
  for var I := 0 to FItems.Count - 1 do
  begin
    Item := FItems[I];
    WriteLn(ToString(Item));
  end;
end;

var
  IntContainer: TContainer<Integer>;
  StrContainer: TContainer<string>;
begin
  IntContainer := TContainer<Integer>.Create(
    function(const V: Integer): string
    begin
      Result := IntToStr(V);
    end);
  try
    IntContainer.Add(10);
    IntContainer.Add(20);
    IntContainer.Add(30);
    IntContainer.Print(
      function(const V: Integer): string
      begin
        Result := IntToStr(V);
      end);
  finally
    IntContainer.Free;
  end;

  StrContainer := TContainer<string>.Create(
    function(const V: string): string
    begin
      Result := V;
    end);
  try
    StrContainer.Add('Hello');
    StrContainer.Add('World');
    StrContainer.Print(
      function(const V: string): string
      begin
        Result := V;
      end);
  finally
    StrContainer.Free;
  end;
end.
