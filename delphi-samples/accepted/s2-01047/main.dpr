program BubbleSortWithAnonymousMethod;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  ISorter = interface
    procedure Sort(List: TList<Integer>);
  end;

  TBubbleSorter = class(TInterfacedObject, ISorter)
  public
    procedure Sort(List: TList<Integer>);
  end;

{ TBubbleSorter }

procedure TBubbleSorter.Sort(List: TList<Integer>);
var
  Swapped: Boolean;
  Compare: function(A, B: Integer): Integer;
begin
  Compare := function(A, B: Integer): Integer
  begin
    if A < B then
      Result := -1
    else if A > B then
      Result := 1
    else
      Result := 0;
  end;

  Swapped := True;
  while Swapped do
  begin
    Swapped := False;
    for var i := 0 to List.Count - 2 do
    begin
      if Compare(List[i], List[i + 1]) = 1 then
      begin
        List.Exchange(i, i + 1);
        Swapped := True;
      end;
    end;
  end;
end;

var
  Sorter: ISorter;
  Numbers: TList<Integer>;
begin
  Numbers := TList<Integer>.Create;
  try
    Numbers.Add(5);
    Numbers.Add(2);
    Numbers.Add(8);
    Numbers.Add(1);
    Numbers.Add(3);

    Sorter := TBubbleSorter.Create;
    Sorter.Sort(Numbers);

    for var Number in Numbers do
      Writeln(Number);
  finally
    Numbers.Free;
  end;
end.
