program SumEvenNumbers;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TParseState = (psSuccess, psInvalid);

var
  inputLine: string;
  sum: Integer;
  parseState: TParseState;
  parts: TArray<string>;
  i: Integer;
  temp: Integer;
begin
  sum := 0;
  parseState := psSuccess;
  inputLine := '1,2,abc,4,5,xyz,6';
  parts := inputLine.Split([','], TStringSplitOptions.None);
  for var i := 0 to High(parts) do
  begin
    if TryStrToInt(parts[i], temp) then
    begin
      if (temp mod 2) = 0 then
        sum := sum + temp;
    end
    else
    begin
      Writeln('Warning: Skipping invalid value "', parts[i], '"');
    end;
  end;
  Writeln('Sum of even numbers: ', sum);
end.
