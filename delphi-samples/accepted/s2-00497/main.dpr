program GenericNumberParser;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TNumberParser<T> = class
  public
    function Parse(const S: string): T;
  end;

function TNumberParser<T>.Parse(const S: string): T;
begin
  if not TryStrToInt(S, Result) then
    raise Exception.CreateFmt('Not a number: %s', [S]);
end;

var
  Parser: TNumberParser<Integer>;
begin
  Parser := TNumberParser<Integer>.Create;
  try
    try
      WriteLn(Parser.Parse('123'));
    except
      on E: Exception do
        WriteLn('Error: ', E.Message);
    end;
    try
      WriteLn(Parser.Parse('abc'));
    except
      on E: Exception do
        WriteLn('Error: ', E.Message);
    end;
  finally
    Parser.Free;
  end;
end.
