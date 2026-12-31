program SortPeople;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Generics.Defaults;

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
  P: Person;
begin
  People := TList<Person>.Create;
  try
    P := Person.Create;
    P.Name := 'Alice';
    People.Add(P);

    P := Person.Create;
    P.Name := 'Bob';
    People.Add(P);

    P := Person.Create;
    P.Name := 'Charlie';
    People.Add(P);

    People.Sort(TComparer<Person>.Construct(
      function(const A, B: Person): Integer
      begin
        Result := A.Name.CompareTo(B.Name);
      end
    ));

    for P in People do
    begin
      Writeln(P.Name);
      P.Free;
    end;

  finally
    People.Free;
  end;
end.
