program FindPeople;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Generics.Defaults;

type
  TPerson = record
    Name: string;
    Age: Integer;
    class function FindByAge(const People: TList<TPerson>; Age: Integer): TList<TPerson>; static;
  end;

class function TPerson.FindByAge(const People: TList<TPerson>; Age: Integer): TList<TPerson>;
var
  ResultList: TList<TPerson>;
  P: TPerson;
begin
  ResultList := TList<TPerson>.Create;
  try
    for P in People do
      if P.Age = Age then
        ResultList.Add(P);
    ResultList.Sort(TComparer<TPerson>.Construct(
      function(const A, B: TPerson): Integer
      begin
        Result := CompareStr(A.Name, B.Name);
      end));
    Result := ResultList;
  except
    ResultList.Free;
    raise;
  end;
end;

var
  People: TList<TPerson>;
  P: TPerson;
  Matches: TList<TPerson>;
begin
  People := TList<TPerson>.Create;
  try
    P.Name := 'Alice'; P.Age := 30; People.Add(P);
    P.Name := 'Bob'; P.Age := 25; People.Add(P);
    P.Name := 'Charlie'; P.Age := 30; People.Add(P);
    P.Name := 'David'; P.Age := 25; People.Add(P);

    Writeln('People aged 30:');
    Matches := TPerson.FindByAge(People, 30);
    try
      for P in Matches do
        Writeln(P.Name);
    finally
      Matches.Free;
    end;
  finally
    People.Free;
  end;
end.
