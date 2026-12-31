program ParseCSV;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.StrUtils;

type
  TPerson = record
    Name: string;
    Age: Integer;
  end;

var
  Lines: TStringList;
  People: TList<TPerson>;
  Line: string;
  Parts: TStringArray;
  P: TPerson;
  S: TStringStream;
begin
  S := TStringStream.Create('', TEncoding.Default);
  try
    S.CopyFrom(Input, Input.Size);
    Lines := TStringList.Create;
    try
      Lines.LoadFromStream(S);
      People := TList<TPerson>.Create;
      try
        for Line in Lines do
        begin
          Parts := Line.Split([',']);
          if Length(Parts) = 2 then
          begin
            P.Name := Parts[0].Trim;
            P.Age := StrToIntDef(Parts[1].Trim, 0);
            People.Add(P);
          end;
        end;

        for P in People do
          Writeln('Name: ', P.Name, ', Age: ', P.Age);
      finally
        People.Free;
      end;
    finally
      Lines.Free;
    end;
  finally
    S.Free;
  end;
end.
