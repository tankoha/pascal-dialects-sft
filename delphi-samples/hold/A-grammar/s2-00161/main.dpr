program DaysBetweenDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  TDateHelper = class
  public
    class function DaysBetween<T>(Date1, Date2: T): Integer;
  end;

class function TDateHelper.DaysBetween<T>(Date1, Date2: T): Integer;
begin
  if Date1 > Date2 then
    raise Exception.Create('First date must not be later than second date');
  Result := DaysBetween(Date1, Date2);
end;

var
  Date1, Date2: TDate;
begin
  try
    // Valid pair
    Date1 := EncodeDate(2023, 1, 1);
    Date2 := EncodeDate(2023, 1, 10);
    try
      Writeln('Valid pair: ', TDateHelper.DaysBetween<TDate>(Date1, Date2), ' days');
    except
      on E: Exception do
        Writeln('Exception: ', E.Message);
    end;

    // Invalid pair 1
    Date1 := EncodeDate(2023, 1, 10);
    Date2 := EncodeDate(2023, 1, 1);
    try
      Writeln('Invalid pair 1: ', TDateHelper.DaysBetween<TDate>(Date1, Date2), ' days');
    except
      on E: Exception do
        Writeln('Exception: ', E.Message);
    end;

    // Invalid pair 2
    Date1 := EncodeDate(2023, 2, 1);
    Date2 := EncodeDate(2023, 1, 31);
    try
      Writeln('Invalid pair 2: ', TDateHelper.DaysBetween<TDate>(Date1, Date2), ' days');
    except
      on E: Exception do
        Writeln('Exception: ', E.Message);
    end;
  except
    on E: Exception do
      Writeln('Unhandled exception: ', E.Message);
  end;
end.
