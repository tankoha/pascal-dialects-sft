program EmailValidatorDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  EmailValidator = class
  public
    function Validate(const Email: string): Boolean; virtual;
  end;

  StrictEmailValidator = class(EmailValidator)
  public
    function Validate(const Email: string): Boolean; override;
  end;

{ EmailValidator }

function EmailValidator.Validate(const Email: string): Boolean;
begin
  Result := (Pos('@', Email) > 0) and (Pos('.', Email) > Pos('@', Email));
end;

{ StrictEmailValidator }

function StrictEmailValidator.Validate(const Email: string): Boolean;
begin
  Result := inherited Validate(Email) and
            (Pos(' ', Email) = 0) and
            (Length(Email) > 5);
end;

var
  Validator: StrictEmailValidator;
  Email: string;
begin
  Validator := StrictEmailValidator.Create;
  try
    Email := 'user@example.com';
    try
      if Validator.Validate(Email) then
        Writeln('Valid email address')
      else
        raise Exception.Create('Invalid email format');
    except
      on E: Exception do
        Writeln(E.Message);
    end;
  finally
    Validator.Free;
  end;
end.
