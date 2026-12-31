program PeopleAges;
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
  P: TPerson;
  SumAges, Count: Integer;
begin
  People := TList<TPerson>.Create;
  try
    P.Name := 'Alice'; P.Age := 25; People.Add(P);
    P.Name := 'Bob'; P.Age := 30; People.Add(P);
    P.Name := 'Charlie'; P.Age := 35; People.Add(P);

    SumAges := 0;
    Count := 0;
    for P in People do
    begin
      WriteLn(P.Name, ' ', P.Age);
      SumAges := SumAges + P.Age;
      Inc(Count);
    end;

    if Count > 0 then
      WriteLn('Average age: ', SumAges div Count);
  finally
    People.Free;
  end;
end.
