program IntListDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  IntList = class
  private
    FList: TList<Integer>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Value: Integer);
    function Max: Integer;
    procedure Print;
  end;

{ IntList }

constructor IntList.Create;
begin
  FList := TList<Integer>.Create;
end;

destructor IntList.Destroy;
begin
  FList.Free;
  inherited;
end;

procedure IntList.Add(Value: Integer);
begin
  FList.Add(Value);
end;

function IntList.Max: Integer;
var
  I: Integer;
begin
  if FList.Count = 0 then
    Result := 0
  else
  begin
    Result := FList[0];
    for I := 1 to FList.Count - 1 do
      if FList[I] > Result then
        Result := FList[I];
  end;
end;

procedure IntList.Print;
var
  I: Integer;
begin
  if FList.Count > 0 then
  begin
    Write(FList[0]);
    for I := 1 to FList.Count - 1 do
      Write(' ', FList[I]);
    Writeln;
  end;
end;

var
  List: IntList;
begin
  List := IntList.Create;
  try
    List.Add(5);
    List.Add(10);
    List.Add(3);
    List.Add(15);
    Writeln('Max: ', List.Max);
    List.Print;
  finally
    List.Free;
  end;
end.
