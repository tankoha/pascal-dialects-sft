program ExceptionDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  CustomException = class(Exception)
  public
    constructor Create(const Msg: string);
  end;

constructor CustomException.Create(const Msg: string);
begin
  inherited Create(Msg);
end;

var
  N: Integer;
begin
  try
    N := 5;
    if N < 0 then
      raise CustomException.Create('Negative number')
    else if N > 100 then
      raise CustomException.Create('Number too large')
    else
      Writeln('Valid number: ', N);
  except
    on E: Exception do
      Writeln('Exception: ', E.Message);
  end;
end.
