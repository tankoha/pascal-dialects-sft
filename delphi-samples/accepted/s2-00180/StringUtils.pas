unit StringUtils;

interface

uses
  System.SysUtils;

type
  TStringCase = (scLower, scUpper, scOriginal);

  TStringCaseHelper = class
  public
    class function ChangeCase<T>(const S: string; CaseKind: TStringCase): string; static;
  end;

implementation

class function TStringCaseHelper.ChangeCase<T>(const S: string; CaseKind: TStringCase): string;
begin
  case CaseKind of
    scLower: Result := S.ToLower;
    scUpper: Result := S.ToUpper;
    scOriginal: Result := S;
  end;
end;

end.
