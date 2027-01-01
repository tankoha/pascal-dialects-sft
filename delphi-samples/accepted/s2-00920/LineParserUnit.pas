unit LineParserUnit;

interface

uses
  System.Classes, System.SysUtils;

type
  TParsedLine = record
    Words: TArray<string>;
  end;

  TLineParser = class
  public
    function Parse(const Line: string): TParsedLine;
  end;

implementation

{ TLineParser }

function TLineParser.Parse(const Line: string): TParsedLine;
var
  Parts: TArray<string>;
  I: Integer;
begin
  Parts := Line.Split([' '], TStringSplitOptions.None);
  SetLength(Result.Words, Length(Parts));
  I := 0;
  for var S in Parts do
  begin
    if S <> '' then
    begin
      Result.Words[I] := S;
      Inc(I);
    end;
  end;
  SetLength(Result.Words, I);
end;

end.
