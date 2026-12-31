program SortStrings;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Generics.Defaults;

type
  TStringComparer = reference to function(const A, B: string): Integer;
  StringSorter = class
  public
    procedure SortStrings(const Strings: TList<string>; const CompareFunc: TStringComparer);
  end;

procedure StringSorter.SortStrings(const Strings: TList<string>; const CompareFunc: TStringComparer);
var
  Comparer: TComparer<string>;
begin
  Comparer := TComparer<string>.Construct(CompareFunc);
  Strings.Sort(Comparer);
end;

var
  Sorter: StringSorter;
  Strings: TList<string>;
  I: Integer;
begin
  Strings := TList<string>.Create;
  try
    Strings.Add('banana');
    Strings.Add('Apple');
    Strings.Add('cherry');

    Sorter := StringSorter.Create;
    try
      Sorter.SortStrings(Strings, function(const A, B: string): Integer
        begin
          Result := CompareStr(A, B);
        end);
    finally
      Sorter.Free;
    end;

    for I := 0 to Strings.Count - 1 do
      Writeln(Strings[I]);
  finally
    Strings.Free;
  end;
end.
