program InterfaceSorter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Defaults;

type
  ISorter = interface
    procedure SortArray(var Arr: array of Integer; CompareFunc: TComparer<Integer>);
  end;

  TIntegerSorter = class(TInterfacedObject, ISorter)
  public
    procedure SortArray(var Arr: array of Integer; CompareFunc: TComparer<Integer>);
  end;

{ TIntegerSorter }

procedure TIntegerSorter.SortArray(var Arr: array of Integer; CompareFunc: TComparer<Integer>);
begin
  TArray.Sort<Integer>(Arr, CompareFunc);
end;

var
  Arr: array[0..4] of Integer;
  Sorter: ISorter;
begin
  Arr[0] := 5; Arr[1] := 2; Arr[2] := 8; Arr[3] := 1; Arr[4] := 3;

  Sorter := TIntegerSorter.Create;

  // Sort in ascending order
  Sorter.SortArray(Arr, TComparer<Integer>.Construct(
    function(const A, B: Integer): Integer
    begin
      Result := A - B;
    end
  ));
  for var I := 0 to High(Arr) do
    Write(Arr[I], ' ');
  Writeln;

  // Sort in descending order
  Sorter.SortArray(Arr, TComparer<Integer>.Construct(
    function(const A, B: Integer): Integer
    begin
      Result := B - A;
    end
  ));
  for var I := 0 to High(Arr) do
    Write(Arr[I], ' ');
  Writeln;
end.
