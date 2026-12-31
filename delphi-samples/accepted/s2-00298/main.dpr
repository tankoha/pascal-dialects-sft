program TextReport;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  IFormatter = interface
    procedure Format(Values: array of Integer);
  end;

  TTextFormatter = class(TInterfacedObject, IFormatter)
  public
    procedure Format(Values: array of Integer);
  end;

procedure TTextFormatter.Format(Values: array of Integer);
var
  I: Integer;
begin
  if Length(Values) = 0 then
    raise Exception.Create('Empty values array');
  WriteLn('+-----+-----+');
  WriteLn('| Val | Sqr |');
  WriteLn('+-----+-----+');
  for I := 0 to High(Values) do
  begin
    WriteLn('| ', Values[I]:5, ' | ', Values[I] * Values[I]:5, ' |');
  end;
  WriteLn('+-----+-----+');
end;

var
  Formatter: IFormatter;
begin
  Formatter := TTextFormatter.Create;
  try
    Formatter.Format([1, 2, 3]);
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
