program InputValidator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TValidator = reference to function(Value: string): Boolean;

var
  IsValid: TValidator;
  Inputs: array of string;
  Attempts: Integer;
begin
  IsValid := function(Value: string): Boolean
  begin
    Result := (Length(Value) > 0) and (StrToIntDef(Value, -1) > 0);
  end;

  Inputs := ['abc', '0', '42'];
  Attempts := 0;
  while (Attempts < 3) and (Attempts < Length(Inputs)) do
  begin
    Attempts := Attempts + 1;
    if IsValid(Inputs[Attempts - 1]) then
      Writeln('Valid input: ', Inputs[Attempts - 1])
    else
      Writeln('Invalid input: ', Inputs[Attempts - 1]);
  end;
end.
