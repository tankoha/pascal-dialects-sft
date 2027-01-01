program StringValidatorProgram;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IStringValidator = interface
    function Validate(const S: string): Boolean;
  end;

  StringValidator = class(TInterfacedObject, IStringValidator)
  public
    function Validate(const S: string): Boolean;
  end;

function StringValidator.Validate(const S: string): Boolean;
begin
  Result := (S <> '') and (Pos(' ', S) = 0);
end;

var
  Validator: IStringValidator;
  TestStrings: array[0..3] of string;
begin
  Validator := StringValidator.Create;
  try
    TestStrings[0] := 'Hello';
    TestStrings[1] := '';
    TestStrings[2] := 'NoSpaces';
    TestStrings[3] := 'With Space';

    for var i := 0 to High(TestStrings) do
    begin
      try
        if Validator.Validate(TestStrings[i]) then
          Writeln('Valid')
        else
          Writeln('Invalid');
      except
        on E: Exception do
          Writeln('Error: ', E.Message);
      end;
    end;
  finally
    Validator := nil;
  end;
end.
