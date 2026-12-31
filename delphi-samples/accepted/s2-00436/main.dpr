program StringSplitJoin;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  StringUtils = class
  public
    class function SplitAndJoin(const S, SplitDelimiter, JoinDelimiter: string): string;
  end;

{ StringUtils }

class function StringUtils.SplitAndJoin(const S, SplitDelimiter, JoinDelimiter: string): string;
var
  Parts: TArray<string>;
begin
  Parts := S.Split([SplitDelimiter]);
  Result := String.Join(JoinDelimiter, Parts);
end;

var
  Result: string;
begin
  Result := StringUtils.SplitAndJoin('one-two-three', '-', ',');
  Writeln(Result);
end.
