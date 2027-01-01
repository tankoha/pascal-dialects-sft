program ContainerDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Types, System.TypInfo;

type
  TColor = (Red, Green, Blue);

  Container<T> = class
  private
    FItems: TList<T>;
  public
    property Items: TList<T> read FItems;
    constructor Create;
    destructor Destroy; override;
    procedure Add(Item: T);
    procedure Remove(Item: T);
  end;

{ Container<T> }

constructor Container<T>.Create;
begin
  FItems := TList<T>.Create;
end;

destructor Container<T>.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure Container<T>.Add(Item: T);
begin
  FItems.Add(Item);
end;

procedure Container<T>.Remove(Item: T);
var
  Index: Integer;
begin
  Index := FItems.IndexOf(Item);
  if Index >= 0 then
    FItems.Delete(Index);
end;

var
  ColorContainer: Container<TColor>;
  C: TColor;
begin
  ColorContainer := Container<TColor>.Create;
  try
    ColorContainer.Add(Red);
    ColorContainer.Add(Green);
    ColorContainer.Add(Blue);

    Writeln('After adding items:');
    for C in ColorContainer.Items do
      Writeln(GetEnumName(TypeInfo(TColor), Ord(C)));

    ColorContainer.Remove(Green);

    Writeln('After removing Green:');
    for C in ColorContainer.Items do
      Writeln(GetEnumName(TypeInfo(TColor), Ord(C)));
  finally
    ColorContainer.Free;
  end;
end.
