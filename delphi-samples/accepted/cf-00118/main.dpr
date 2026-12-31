program Validators;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  EBadCode = class(Exception);
  IValidator = interface
    ['{5B0E3C52-7A41-4B8E-9D0A-3F6C1E2D4A77}']
    procedure Check(const S: string);
  end;
  TCodeValidator = class(TInterfacedObject, IValidator)
    procedure Check(const S: string);
  end;

procedure TCodeValidator.Check(const S: string);
var
  I: Integer;
begin
  if Length(S) <> 4 then
    raise EBadCode.CreateFmt('"%s" has %d characters', [S, Length(S)]);
  for I := 1 to Length(S) do
    if not (S[I] in ['A'..'Z', '0'..'9']) then
      raise EBadCode.CreateFmt('"%s" is wrong at %d', [S, I]);
end;

const
  Codes: array[0..2] of string = ('AB12', 'AB1', 'A-34');
var
  V: IValidator;
  I: Integer;
begin
  V := TCodeValidator.Create;
  for I := 0 to High(Codes) do
    try
      V.Check(Codes[I]);
      WriteLn(Codes[I], ' ok');
    except
      on E: EBadCode do
        WriteLn(E.Message);
    end;
end.
