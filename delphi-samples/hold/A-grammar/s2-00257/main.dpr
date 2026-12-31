program GenericRecord;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TValidator = class
  public
    class function Validate<T>(value: T; min, max: Integer): Boolean;
  end;

{ TValidator }

class function TValidator.Validate<T>(value: T; min, max: Integer): Boolean;
var
  intValue: Integer;
begin
  try
    intValue := StrToInt(value.ToString);
  except
    on E: Exception do
      raise Exception.Create('Value is not a number');
  end;
  if (intValue < min) or (intValue > max) then
    raise Exception.Create('Value out of range');
  Result := True;
end;

var
  validator: TValidator;
begin
  validator := TValidator.Create;
  try
    if TValidator.Validate<Integer>(42, 1, 100) then
      WriteLn('Valid');
  except
    on E: Exception do
      WriteLn('Error: ' + E.Message);
  finally
    validator.Free;
  end;
end.
