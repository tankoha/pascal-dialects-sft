program DateEventDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.DateUtils;

type
  DateEvent = class
  private
    FDate: TDate;
    FDescription: string;
  public
    property Date: TDate read FDate write FDate;
    property Description: string read FDescription write FDescription;
    function Format: string; virtual;
  end;

  Birthday = class(DateEvent)
  public
    function Format: string; override;
  end;

{ DateEvent }

function DateEvent.Format: string;
begin
  Result := FormatDateTime('yyyy-mm-dd', FDate) + ': ' + FDescription;
end;

{ Birthday }

function Birthday.Format: string;
begin
  Result := 'Birthday on ' + FormatDateTime('yyyy-mm-dd', FDate) + ': ' + FDescription;
end;

var
  Event: Birthday;
begin
  Event := Birthday.Create;
  try
    Event.Date := EncodeDate(1990, 5, 15);
    Event.Description := 'Alice''s birthday';
    Writeln(Event.Format);
  finally
    Event.Free;
  end;
end.
