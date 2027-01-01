program SumParser;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  EParseError = class(Exception);
  TNumberParser = class
  public
    function Parse(const S: string): Integer;
  end;

function TNumberParser.Parse(const S: string): Integer;
begin
  if not TryStrToInt(S, Result) then
    raise EParseError.CreateFmt('Cannot parse "%s" as integer', [S]);
end;

var
  Parser: TNumberParser;
  Sum: Integer;
begin
  Parser := TNumberParser.Create;
  try
    Sum := 0;
    try
      Sum := Sum + Parser.Parse('123');
      Sum := Sum + Parser.Parse('456');
      try
        Sum := Sum + Parser.Parse('abc');
      except
        on E: EParseError do
          Writeln('Parsing error: ', E.Message);
      end;
      Sum := Sum + Parser.Parse('789');
    except
      on E: EParseError do
        Writeln('Parsing error: ', E.Message);
    end;
    Writeln('Sum: ', Sum);
  finally
    Parser.Free;
  end;
end.
