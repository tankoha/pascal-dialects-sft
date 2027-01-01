program StringSetDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  StringSet = class
  private
    FItems: TStringList;
  public
    constructor Create;
    destructor Destroy; override;
    function Add(const S: string): Boolean;
    function Contains(const S: string): Boolean;
    function Count: Integer;
    procedure Print;
    procedure AddRange(const Items: array of string);
  end;

{ StringSet }

constructor StringSet.Create;
begin
  FItems := TStringList.Create;
  FItems.Sorted := True;
  FItems.Duplicates := dupIgnore;
end;

destructor StringSet.Destroy;
begin
  FItems.Free;
  inherited;
end;

function StringSet.Add(const S: string): Boolean;
begin
  Result := FItems.IndexOf(S) = -1;
  if Result then
    FItems.Add(S);
end;

function StringSet.Contains(const S: string): Boolean;
begin
  Result := FItems.IndexOf(S) > -1;
end;

function StringSet.Count: Integer;
begin
  Result := FItems.Count;
end;

procedure StringSet.Print;
var
  I: Integer;
begin
  for I := 0 to FItems.Count - 1 do
    Writeln(FItems[I]);
end;

procedure StringSet.AddRange(const Items: array of string);
var
  I: Integer;
begin
  for I := Low(Items) to High(Items) do
    Add(Items[I]);
end;

var
  labelText: StringSet;
begin
  labelText := StringSet.Create;
  try
    labelText.Add('apple');
    labelText.Add('banana');
    labelText.Add('apple'); // duplicate, ignored
    labelText.Add('cherry');
    Writeln('Set contents:');
    labelText.Print;
    Writeln('Count: ', labelText.Count);
  finally
    labelText.Free;
  end;
end.
