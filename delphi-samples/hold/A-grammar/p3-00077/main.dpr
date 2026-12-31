program GenericExceptionDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TGenericException<T> = class(Exception)
  public
    Value: T;
    constructor Create(const Msg: string; const AValue: T);
  end;

var
  Ex: Exception;
begin
  try
    raise TGenericException<Double>.Create('Invalid value', 3.14);
  except
    on E: TGenericException<Double> do
    begin
      Writeln('Caught: ', E.Message);
      Writeln('Value: ', E.Value:0:2);
    end;
  end;
end.

{ TGenericException<Double> }

constructor TGenericException<Double>.Create(const Msg: string; const AValue: Double);
begin
  inherited Create(Msg);
  Value := AValue;
end;
