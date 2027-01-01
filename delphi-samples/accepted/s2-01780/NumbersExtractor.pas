unit NumbersExtractor;

interface

uses
  System.SysUtils, System.Generics.Defaults;

function ExtractNumbers(const S: string): string;
implementation

function ExtractNumbers(const S: string): string;
var
  ResultStr: string;
  C: Char;
begin
  ResultStr := '';
  for C in S do
    if C in ['0'..'9'] then
      ResultStr := ResultStr + C;
  Result := ResultStr;
end;

end.
