program ColorFilter;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Types, System.Generics.Collections, System.TypInfo;

type
  TColor = (Red, Green, Blue, Yellow, Orange, Purple, Black, White);

  TFilter<T> = class
  public
    class function FilterByStartChar(const Values: TArray<T>; Char: Char): TArray<T>;
  end;

{ TFilter<T> }

class function TFilter<T>.FilterByStartChar(const Values: TArray<T>; Char: Char): TArray<T>;
var
  ResultList: TList<T>;
  I: Integer;
  EnumName: string;
begin
  ResultList := TList<T>.Create;
  try
    for I := 0 to High(Values) do
    begin
      EnumName := GetEnumName(TypeInfo(T), Ord(Values[I]));
      if EnumName[1] = UpperCase(Char)[1] then
        ResultList.Add(Values[I]);
    end;
    SetLength(Result, ResultList.Count);
    for I := 0 to ResultList.Count - 1 do
      Result[I] := ResultList[I];
  finally
    ResultList.Free;
  end;
end;

var
  Colors: TArray<TColor>;
  FilteredColors: TArray<TColor>;
  I: Integer;
begin
  SetLength(Colors, 8);
  Colors[0] := Red;
  Colors[1] := Green;
  Colors[2] := Blue;
  Colors[3] := Yellow;
  Colors[4] := Orange;
  Colors[5] := Purple;
  Colors[6] := Black;
  Colors[7] := White;

  FilteredColors := TFilter<TColor>.FilterByStartChar(Colors, 'B');
  for I := 0 to High(FilteredColors) do
    Writeln(GetEnumName(TypeInfo(TColor), Ord(FilteredColors[I])));
end.
