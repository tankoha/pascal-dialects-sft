program ExceptionDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.StrUtils;

type
  TBaseException = class(Exception)
  public
    constructor Create(const Msg: string);
  end;

  TDerivedException = class(TBaseException)
  public
    constructor Create(const Msg: string);
  end;

{ TBaseException }

constructor TBaseException.Create(const Msg: string);
begin
  inherited Create(Msg);
end;

{ TDerivedException }

constructor TDerivedException.Create(const Msg: string);
begin
  inherited Create(Msg);
end;

var
  S: string;
begin
  S := 'Hello, World!';
  try
    if S.Length > 10 then
      raise TDerivedException.Create('String too long');
    Writeln('String length is ', S.Length);
  except
    on E: TDerivedException do
      Writeln('Derived exception: ', E.Message);
    on E: Exception do
      Writeln('Base exception: ', E.Message);
  end;
end.
