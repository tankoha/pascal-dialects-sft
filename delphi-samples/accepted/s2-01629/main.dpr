program SumEvenNumbers;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.StrUtils;

var
  CSV: string;
  Parts: TArray<string>;
  Sum: Integer;
  I: Integer;
begin
  CSV := '1,2,3,4,5,6';
  Parts := CSV.Split([',']);
  Sum := 0;
  for I := 0 to High(Parts) do
  begin
    var Value := StrToIntDef(Parts[I], 0);
    if (Value mod 2 = 0) and (Value <> 0) then
      Sum := Sum + Value;
  end;
  WriteLn(Sum);
end.
