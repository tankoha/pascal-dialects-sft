program ConvertToDelphi;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TPerson = record
    Name: string;
    Age: Integer;
    function ToString: string;
  end;

function TPerson.ToString: string;
begin
  Result := Name + ' (' + IntToStr(Age) + ')';
end;

var
  People: TList<TPerson>;
  P: TPerson;
begin
  People := TList<TPerson>.Create;
  try
    P.Name := 'Alice'; P.Age := 30; People.Add(P);
    P.Name := 'Bob'; P.Age := 25; People.Add(P);
    P.Name := 'Charlie'; P.Age := 35; People.Add(P);

    for P in People do
      Writeln(P.ToString);
  finally
    People.Free;
  end;
end.
