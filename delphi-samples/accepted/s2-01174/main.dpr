program EmailValidator;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IEmailValidator = interface
    function IsValid(const Email: string): Boolean;
  end;

  TEmailValidator = class(TInterfacedObject, IEmailValidator)
  public
    function IsValid(const Email: string): Boolean;
  end;

function TEmailValidator.IsValid(const Email: string): Boolean;
var
  AtPos, DotPos: Integer;
begin
  Result := False;
  AtPos := Pos('@', Email);
  DotPos := Pos('.', Email);
  if (AtPos > 0) and (DotPos > AtPos) and (DotPos < Length(Email)) then
    Result := True;
end;

var
  Email: string;
  Validator: IEmailValidator;
begin
  Validator := TEmailValidator.Create;
  try
    Email := 'test@example.com';

    if Validator.IsValid(Email) then
      Writeln('Valid email address.')
    else
      Writeln('Invalid email address.');
  finally
    Validator := nil;
  end;
end.
