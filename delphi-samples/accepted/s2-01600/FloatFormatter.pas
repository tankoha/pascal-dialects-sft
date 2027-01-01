unit FloatFormatter;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  TFloatFormatter = class
  public
    class function FormatFloatsToCSV<T>(const Values: TList<T>): string;
  end;

implementation

{ TFloatFormatter }

class function TFloatFormatter.FormatFloatsToCSV<T>(const Values: TList<T>): string;
var
  ResultStr: TStringBuilder;
  i: Integer;
begin
  ResultStr := TStringBuilder.Create;
  try
    for i := 0 to Values.Count - 1 do
    begin
      if i > 0 then
        ResultStr.Append(',');
      ResultStr.Append(Format('%.2f', [Values[i]]));
    end;
    Result := ResultStr.ToString;
  finally
    ResultStr.Free;
  end;
end;

end.
