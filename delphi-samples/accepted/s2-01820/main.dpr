program TestBinarySearch;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults, BinarySearch;

var
  Items: TList<Integer>;
  Searcher: TBinarySearcher;
  Result: Integer;
begin
  Items := TList<Integer>.Create;
  try
    Items.AddRange([1, 3, 5, 7, 9, 11, 13, 15, 17, 19]);
    Searcher := TBinarySearcher.Create;
    try
      Result := Searcher.Search(Items, 7);
      Writeln('Index of 7: ', Result);
      Result := Searcher.Search(Items, 10);
      Writeln('Index of 10: ', Result);
      Result := Searcher.Search(Items, 1);
      Writeln('Index of 1: ', Result);
    finally
      Searcher.Free;
    end;
  finally
    Items.Free;
  end;
end.
