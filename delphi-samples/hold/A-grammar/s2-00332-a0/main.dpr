program SortPeople;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  Person = class
  private
    FName: string;
  public
    property Name: string read FName write FName;
    function CompareTo(const Other: Person; const CompareFunc: TComparer<Person>): Integer;
  end;

function Person.CompareTo(const Other: Person; const CompareFunc: TComparer<Person>): Integer;
begin
  Result := CompareFunc.Compare(self, Other);
end;

var
  People: TList<Person>;
  P1, P2, P3: Person;
begin
  People := TList<Person>.Create;
  try
    P1 := Person.Create;
    P1.Name := 'Alice';

    P2 := Person.Create;
    P2.Name := 'Bob';

    P3 := Person.Create;
    P3.Name := 'Charlie';

    People.Add(P1);
    People.Add(P2);
    People.Add(P3);

    People.Sort(TComparer<Person>.Construct(
      function(const A, B: Person): Integer
      begin
        Result := A.Name.CompareTo(B.Name);
      end
    ));

    for var P in People do
      Writeln(P.Name);

  finally
    People.Free;
  end;
end.
