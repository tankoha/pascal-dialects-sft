program TextReport;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TStatus = (tsActive, tsInactive, tsPending);

  TRecord = record
    ID: Integer;
    Name: string;
    Status: TStatus;
  end;

function GetStatusName(S: TStatus): string;
begin
  case S of
    tsActive: Result := 'Active';
    tsInactive: Result := 'Inactive';
    tsPending: Result := 'Pending';
  end;
end;

function FormatReport(Records: TList<TRecord>): string;
var
  Report: string;
  R: TRecord;
begin
  Report := 'ID' + #9 + 'Name' + #9 + 'Status' + sLineBreak;
  for var i := 0 to Records.Count - 1 do
  begin
    R := Records[i];
    Report := Report + IntToStr(R.ID) + #9 + R.Name + #9 + GetStatusName(R.Status) + sLineBreak;
  end;
  Result := Report;
end;

var
  Records: TList<TRecord>;
  R: TRecord;
begin
  Records := TList<TRecord>.Create;
  try
    R.ID := 1; R.Name := 'Alice'; R.Status := tsActive; Records.Add(R);
    R.ID := 2; R.Name := 'Bob'; R.Status := tsInactive; Records.Add(R);
    R.ID := 3; R.Name := 'Charlie'; R.Status := tsPending; Records.Add(R);

    Write(FormatReport(Records));
  finally
    Records.Free;
  end;
end.
