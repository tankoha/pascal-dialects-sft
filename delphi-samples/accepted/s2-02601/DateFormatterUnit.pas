unit DateFormatterUnit;

interface

uses
  System.SysUtils, System.Classes;

type
  DateFormatter = class(TObject)
  public
    function FormatDate(Year, Month, Day: Integer): string;
  end;

implementation

function DateFormatter.FormatDate(Year, Month, Day: Integer): string;
begin
  Result := FormatDateTime('yyyy-mm-dd', EncodeDate(Year, Month, Day));
end;

end.
