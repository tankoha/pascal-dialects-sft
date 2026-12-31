program SortPeopleByAge;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TPerson = record
    Name: string;
    Age: Integer;
  end;

var
  People: TList<TPerson>;
  Comparer: IComparer<TPerson>;
  P: TPerson;
begin
  People := TList<TPerson>.Create;
  try
    People.Add((Name: 'Alice'; Age: 30));
    People.Add((Name: 'Bob'; Age: 25));
    People.Add((Name: 'Charlie'; Age: 35));

    Comparer := TComparer<TPerson>.Construct(
      function(const A, B: TPerson): Integer
      begin
        Result := A.Age - B.Age;
      end);
    People.Sort(Comparer);

    for var i := 0 to People.Count - 1 do
    begin
      P := People[i];
      Writeln('Name: ', P.Name, ' Age: ', P.Age);
    end;
  finally
    People.Free;
  end;
end.
