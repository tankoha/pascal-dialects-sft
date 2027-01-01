program BirthdayExample;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  DateEvent = class
  private
    FDateStr: string;
  public
    property DateStr: string read FDateStr write FDateStr;
    function GetDescription: string; virtual;
  end;

  Birthday = class(DateEvent)
  public
    function GetDescription: string; override;
  end;

{ DateEvent }

function DateEvent.GetDescription: string;
begin
  Result := 'Generic date event';
end;

{ Birthday }

function Birthday.GetDescription: string;
begin
  Result := 'Happy Birthday!';
end;

var
  Event: Birthday;
begin
  Event := Birthday.Create;
  try
    Event.DateStr := '2023-12-25';
    Writeln(Event.GetDescription);
  finally
    Event.Free;
  end;
end.
