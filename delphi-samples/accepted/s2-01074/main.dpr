program ParseCSV;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TRecord = record
    Field1, Field2, Field3: string;
  end;

var
  CSV: string;
  Records: TList<TRecord>;
  Rec: TRecord;
  Lines, Fields: TStringList;
begin
  CSV := 'Alice,100,200|Bob,200,300|Charlie,300,400';
  Lines := TStringList.Create;
  try
    Lines.Delimiter := '|';
    Lines.DelimitedText := CSV;
    Records := TList<TRecord>.Create;
    try
      for var I := 0 to Lines.Count - 1 do
      begin
        Fields := TStringList.Create;
        try
          Fields.Delimiter := ',';
          Fields.DelimitedText := Lines[I];
          Rec.Field1 := Fields[0];
          Rec.Field2 := Fields[1];
          Rec.Field3 := Fields[2];
          Records.Add(Rec);
          Writeln(Format('Field1=%s, Field2=%s, Field3=%s', [
            Rec.Field1, Rec.Field2, Rec.Field3]));
        finally
          Fields.Free;
        end;
      end;
    finally
      Records.Free;
    end;
  finally
    Lines.Free;
  end;
end.
