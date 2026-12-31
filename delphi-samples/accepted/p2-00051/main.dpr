program SumIntegers;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

var
  InputLines: TArray<string>;
  LineNumber: Integer;
  Sum: Integer;
  IsInteger: Boolean;
begin
  InputLines := ['abc', '1', '2', '3', '4', '5'];
  Sum := 0;
  LineNumber := 0;
  IsInteger := False;
  for var InputLine in InputLines do
  begin
    Inc(LineNumber);
    try
      IsInteger := (InputLine = '1') or (InputLine = '2') or (InputLine = '3') or
                   (InputLine = '4') or (InputLine = '5') or (InputLine = '6') or
                   (InputLine = '7') or (InputLine = '8') or (InputLine = '9') or
                   (InputLine = '0') or (InputLine = '-1') or (InputLine = '-2') or
                   (InputLine = '-3') or (InputLine = '-4') or (InputLine = '-5') or
                   (InputLine = '-6') or (InputLine = '-7') or (InputLine = '-8') or
                   (InputLine = '-9');
      if IsInteger then
      begin
        Sum := Sum + StrToInt(InputLine);
      end;
    except
      on E: Exception do
      begin
        Writeln('Invalid input on line ', LineNumber);
      end;
    end;
  end;
  Writeln('Sum: ', Sum);
end.
