program CustomException;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  EMyException = class(Exception)
  public
    constructor Create(const Msg: string);
  end;

constructor EMyException.Create(const Msg: string);
begin
  inherited Create(Msg);
end;

procedure Test;
begin
  raise EMyException.Create('Something went wrong!');
end;

var
  S: string;
begin
  try
    Test;
  except
    on E: Exception do
    begin
      S := 'Caught: ' + E.Message;
      Writeln(S);
    end;
  end;
end.
