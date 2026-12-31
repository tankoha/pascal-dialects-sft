unit BubbleSortUnit;

interface

type
  TComparison = reference to function(const A, B: Integer): Integer;

  TBubbleSort = class
  public
    procedure Sort(var Arr: array of Integer; Comparison: TComparison);
  end;

implementation

{ TBubbleSort }

procedure TBubbleSort.Sort(var Arr: array of Integer; Comparison: TComparison);
var
  N: Integer;
  Swapped: Boolean;
  Temp: Integer;
  I: Integer;
begin
  N := Length(Arr);
  repeat
    Swapped := False;
    for I := 0 to N - 2 do
    begin
      if Comparison(Arr[I], Arr[I + 1]) > 0 then
      begin
        Temp := Arr[I];
        Arr[I] := Arr[I + 1];
        Arr[I + 1] := Temp;
        Swapped := True;
      end;
    end;
  until not Swapped;
end;

end.
