program IntegerListSum;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  IntegerList = class
  private
    FList: TList<Integer>;
  public
    constructor Create(const Values: array of Integer);
    function Sum: Integer;
    destructor Destroy; override;
  end;

{ IntegerList }

constructor IntegerList.Create(const Values: array of Integer);
begin
  inherited Create;
  FList := TList<Integer>.Create;
  try
    for var i := 0 to High(Values) do
      FList.Add(Values[i]);
  except
    FList.Free;
    raise;
  end;
end;

function IntegerList.Sum: Integer;
var
  Total: Integer;
begin
  Total := 0;
  for var i := 0 to FList.Count - 1 do
    Total := Total + FList[i];
  Result := Total;
end;

destructor IntegerList.Destroy;
begin
  FList.Free;
  inherited;
end;

var
  List: IntegerList;
  Numbers: array of Integer;
begin
  Numbers := [1, 2, 3, 4, 5];
  List := IntegerList.Create(Numbers);
  try
    Writeln(List.Sum);
  finally
    List.Free;
  end;
end.
