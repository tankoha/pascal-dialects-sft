program SortStrings;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Generics.Defaults;

var
  Words: TList<string>;
begin
  Words := TList<string>.Create;
  try
    Words.Add('banana');
    Words.Add('apple');
    Words.Add('cherry');
    Writeln('Unsorted:');
    for var Word in Words do
      Writeln(Word);

    Words.Sort(TComparer<string>.Construct(
      function(const A, B: string): Integer
      begin
        Result := CompareStr(A, B);
      end));

    Writeln('Sorted:');
    for var Word in Words do
      Writeln(Word);
  finally
    Words.Free;
  end;
end.
