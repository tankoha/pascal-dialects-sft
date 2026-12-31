program DateEvents;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.DateUtils;

type
  DateEvent = class
  public
    EventName: string;
    EventDate: TDate;
    function Describe: string; virtual;
  end;

  Birthday = class(DateEvent)
  public
    function Describe: string; override;
  end;

  Anniversary = class(DateEvent)
  public
    function Describe: string; override;
  end;

{ DateEvent }

function DateEvent.Describe: string;
begin
  Result := EventName + ' on ' + DateToStr(EventDate);
end;

{ Birthday }

function Birthday.Describe: string; override;
begin
  Result := EventName + ' on ' + FormatDateTime('yyyy-mm-dd', EventDate);
end;

{ Anniversary }

function Anniversary.Describe: string; override;
begin
  Result := EventName + ' on ' + FormatDateTime('mm/dd/yyyy', EventDate);
end;

var
  events: TObjectList<DateEvent>;
  event: DateEvent;
begin
  events := TObjectList<DateEvent>.Create;
  try
    events.Add(Birthday.Create);
    events.Items[0].EventName := 'John\'s Birthday';
    events.Items[0].EventDate := EncodeDate(1990, 5, 15);

    events.Add(Anniversary.Create);
    events.Items[1].EventName := 'Wedding Anniversary';
    events.Items[1].EventDate := EncodeDate(2010, 6, 20);

    for var i := 0 to events.Count - 1 do
    begin
      event := events[i];
      try
        Writeln(event.Describe);
      finally
        event.Free;
      end;
    end;
  finally
    events.Free;
  end;
end.
