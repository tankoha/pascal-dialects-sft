unit StringUtils;

interface

type
  TStringUtils = class
  class function Concat(const Args: array of string): string;
  end;

implementation

class function TStringUtils.Concat(const Args: array of string): string;
var
  ResultStr: string;
  i: Integer;
begin
  ResultStr := '';
  for i := Low(Args) to High(Args) do
    ResultStr := ResultStr + Args[i];
  Result := ResultStr;
end;

end.
