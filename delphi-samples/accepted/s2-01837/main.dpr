program ParseCSV;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TPerson = record
    Name, Age: string;
  end;

var
  CSV: string;
  Lines: TStringList;
  People: TList<TPerson>;
  P: TPerson;
  i: Integer;
  CommaPos: Integer;
begin
  CSV := 'Alice,25' + sLineBreak + 'Bob,30' + sLineBreak + 'Charlie,35';
  Lines := TStringList.Create;
  try
    Lines.Text := CSV;

    People := TList<TPerson>.Create;
    try
      for i := 0 to Lines.Count - 1 do
      begin
        CommaPos := Pos(',', Lines[i]);
        P.Name := Copy(Lines[i], 1, CommaPos - 1);
        P.Age := Copy(Lines[i], CommaPos + 1, Length(Lines[i]));
        People.Add(P);
      end;

      for P in People do
        WriteLn(P.Name, ',', P.Age);
    finally
      People.Free;
    end;
  finally
    Lines.Free;
  end;
end.
