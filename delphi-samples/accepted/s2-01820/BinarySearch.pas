unit BinarySearch;

interface

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

type
  TBinarySearcher = class
  public
    function Search(Items: TList<Integer>; Target: Integer): Integer;
  end;

  TIntFunc = reference to function(A, B: Integer): Integer;

implementation

{ TBinarySearcher }

function TBinarySearcher.Search(Items: TList<Integer>; Target: Integer): Integer;
var
  Left, Right, Mid: Integer;
  Comparer: IComparer<Integer>;
  CompareFunc: TIntFunc;
begin
  Comparer := TComparer<Integer>.Construct(
    function(const A, B: Integer): Integer
    begin
      if A < B then Result := -1
      else if A > B then Result := 1
      else Result := 0;
    end);
  Left := 0;
  Right := Items.Count - 1;

  while Left <= Right do
  begin
    Mid := Left + (Right - Left) div 2;
    if Comparer.Compare(Items[Mid], Target) = 0 then
      Exit(Mid)
    else if Comparer.Compare(Items[Mid], Target) < 0 then
      Left := Mid + 1
    else
      Right := Mid - 1;
  end;
  Result := -1;
end;

end.
