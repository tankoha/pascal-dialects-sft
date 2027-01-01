program TestStringUtils;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, StringUtils;

var
  ResultStr: string;
begin
  ResultStr := TStringUtils.Concat(['Hello', ' ', 'World', '!']);
  WriteLn(ResultStr);
end.
