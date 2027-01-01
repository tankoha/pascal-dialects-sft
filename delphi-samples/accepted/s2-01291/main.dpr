program ProcessIntegers;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TProcessingState = (Processing, InvalidInput, Done);

var
  State: TProcessingState = Processing;
  LastValid: Integer;
  S: string;
  Values: array[0..1] of string = ('42', 'abc');
begin
  for var i := 0 to High(Values) do
  begin
    if State = Processing then
    begin
      try
        S := Values[i];
        LastValid := StrToInt(S);
      except
        on E: EConvertError do
        begin
          State := InvalidInput;
          Writeln('Last valid: ', LastValid);
          Writeln('Invalid input: ', S);
        end;
      end;
    end;
  end;
end.
