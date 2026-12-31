program Shelves;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TNameList = TList<string>;
  TShelf = class
  protected
    FNames: TNameList;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Put(const S: string); virtual;
    procedure Print;
  end;
  TLoudShelf = class(TShelf)
    procedure Put(const S: string); override;
  end;

constructor TShelf.Create;
begin
  inherited Create;
  FNames := TNameList.Create;
end;

destructor TShelf.Destroy;
begin
  FNames.Free;
  inherited Destroy;
end;

procedure TShelf.Put(const S: string);
begin
  FNames.Add(S);
end;

procedure TShelf.Print;
var
  I: Integer;
begin
  for I := 0 to FNames.Count - 1 do
    WriteLn(I + 1, ' ', FNames[I], ' ', FNames[I].Length);
end;

procedure TLoudShelf.Put(const S: string);
begin
  inherited Put(S.ToUpper + '!');
end;

var
  Shelf: TShelf;
begin
  Shelf := TShelf.Create;
  try
    Shelf.Put('cup');
    Shelf.Put('plate');
    Shelf.Print;
  finally
    Shelf.Free;
  end;
  Shelf := TLoudShelf.Create;
  try
    Shelf.Put('bowl');
    Shelf.Print;
  finally
    Shelf.Free;
  end;
end.
