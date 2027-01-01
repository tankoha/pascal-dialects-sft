program CSVParser;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  csv: string;
  tokens: TArray<string>;
  i: Integer;
begin
  csv := 'Alice,30,Bob,25,Charlie,35';
  tokens := csv.Split([',']);

  i := 0;
  while i <= High(tokens) - 1 do
  begin
    WriteLn('Name: ' + tokens[i] + ', Age: ' + tokens[i+1]);
    i := i + 2;
  end;
end.
