program DateValidatorDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  EInvalidDate = class(Exception);

  IDateValidator = interface
  ['{B7F53030-5A9A-4886-8C8A-7C0D8E8E8E8E}']
    function IsValidDate(Year, Month, Day: Integer): Boolean;
  end;

  TDateValidator = class(TInterfacedObject, IDateValidator)
  public
    function IsValidDate(Year, Month, Day: Integer): Boolean;
  end;

{ TDateValidator }

function TDateValidator.IsValidDate(Year, Month, Day: Integer): Boolean;
var
  MaxDay: Integer;
begin
  if (Month < 1) or (Month > 12) then
    raise EInvalidDate.CreateFmt('Invalid month: %d', [Month]);

  case Month of
    1, 3, 5, 7, 8, 10, 12:
      MaxDay := 31;
    4, 6, 9, 11:
      MaxDay := 30;
    2:
      begin
        if (Year mod 400 = 0) or ((Year mod 100 <> 0) and (Year mod 4 = 0)) then
          MaxDay := 29
        else
          MaxDay := 28;
      end;
  end;

  if (Day < 1) or (Day > MaxDay) then
    raise EInvalidDate.CreateFmt('Invalid day: %d for month %d', [Day, Month]);

  Result := True;
end;

var
  Validator: IDateValidator;
begin
  Validator := TDateValidator.Create;

  try
    try
      if Validator.IsValidDate(2023, 2, 28) then
        Writeln('Valid date')
      else
        Writeln('Invalid date');
    except
      on E: EInvalidDate do
        Writeln('Invalid date: ', E.Message);
    end;

    try
      if Validator.IsValidDate(2023, 2, 30) then
        Writeln('Valid date')
      else
        Writeln('Invalid date');
    except
      on E: EInvalidDate do
        Writeln('Invalid date: ', E.Message);
    end;
  finally
    Validator := nil;
  end;
end.
