program LeapYearCounter;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  TYear = record
    Value: Integer;
  end;

var
  Years: TList<TYear>;
  Year: TYear;
  LeapCount: Integer;
begin
  Years := TList<TYear>.Create;
  try
    while not Eof do
    begin
      ReadLn(Year.Value);
      Years.Add(Year);
    end;

    LeapCount := 0;
    for var Y in Years do
    begin
      if (Y.Value mod 4 = 0) and ((Y.Value mod 100 <> 0) or (Y.Value mod 400 = 0)) then
        LeapCount := LeapCount + 1;
    end;

    Writeln(LeapCount);
  finally
    Years.Free;
  end;
end.
