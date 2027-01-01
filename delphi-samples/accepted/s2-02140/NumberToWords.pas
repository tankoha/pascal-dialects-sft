unit NumberToWords;

interface

uses
  System.SysUtils, System.Generics.Defaults;

type
  TNumberToWords = class
  public
    class function NumberToWords<T>(Value: T): string; static;
  end;

implementation

{ TNumberToWords }

class function TNumberToWords.NumberToWords<T>(Value: T): string;
var
  Words: array[0..19] of string = ('Zero', 'One', 'Two', 'Three', 'Four', 'Five', 'Six', 'Seven', 'Eight', 'Nine', 'Ten', 'Eleven', 'Twelve', 'Thirteen', 'Fourteen', 'Fifteen', 'Sixteen', 'Seventeen', 'Eighteen', 'Nineteen');
  Tens: array[0..9] of string = ('', '', 'Twenty', 'Thirty', 'Forty', 'Fifty', 'Sixty', 'Seventy', 'Eighty', 'Ninety');
  Scale: array[0..3] of string = ('', 'Thousand', 'Million', 'Billion');
  Num: Int64;
  ResultStr: string;
  i: Integer;
begin
  Num := Int64(Value);
  ResultStr := '';
  for i := 3 downto 0 do
  begin
    if Num >= 1000 then
    begin
      ResultStr := ResultStr + Scale[i] + ' ';
      Num := Num div 1000;
    end;
  end;

  if Num > 0 then
  begin
    if Num < 20 then
      ResultStr := ResultStr + Words[Num] + ' '
    else
    begin
      ResultStr := ResultStr + Tens[Num div 10] + ' ';
      if Num mod 10 <> 0 then
        ResultStr := ResultStr + Words[Num mod 10] + ' ';
    end;
  end;

  if Num = 0 then
    ResultStr := ResultStr + 'Zero ';

  ResultStr := ResultStr.Trim;
  Result := ResultStr;
end;

end.
