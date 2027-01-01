program GenericExceptionHandling;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  ENegativeValue = class(Exception)
  public
    constructor Create(const Msg: string);
  end;

constructor ENegativeValue.Create(const Msg: string);
begin
  inherited Create(Msg);
end;

type
  TProcessor = record
  class function ProcessValue(Value: Integer): Integer; static;
  end;

class function TProcessor.ProcessValue(Value: Integer): Integer; static;
begin
  if Value < 0 then
    raise ENegativeValue.Create('Negative value encountered: ' + IntToStr(Value));
  Result := Value;
end;

var
  TestValues: array of Integer;
begin
  TestValues := [10, -5, 20, -10];
  try
    for var i := 0 to High(TestValues) do
    begin
      try
        TProcessor.ProcessValue(TestValues[i]);
        WriteLn('Processed value: ', TestValues[i]);
      except
        on E: ENegativeValue do
          WriteLn('Error: ', E.Message);
      end;
    end;
  except
    on E: Exception do
      WriteLn('Unexpected error: ', E.ClassName, ': ', E.Message);
  end;
end.
