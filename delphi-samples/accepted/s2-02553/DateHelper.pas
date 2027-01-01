unit DateHelper;

interface

uses
  System.SysUtils, System.DateUtils;

type
  TDateHelper = class
  private
    FDate: TDateTime;
  public
    constructor Create(const ADate: TDateTime);
    function AddDays(Days: Integer): string;
    function SubtractDays(Days: Integer): string;
  end;

implementation

{ TDateHelper }

constructor TDateHelper.Create(const ADate: TDateTime);
begin
  FDate := ADate;
end;

function TDateHelper.AddDays(Days: Integer): string;
begin
  Result := FormatDateTime('yyyy-MM-dd', FDate + Days);
end;

function TDateHelper.SubtractDays(Days: Integer): string;
begin
  Result := FormatDateTime('yyyy-MM-dd', FDate - Days);
end;

end.
