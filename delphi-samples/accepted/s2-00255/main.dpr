program RecordExample;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  IPrintable = interface
    procedure Print;
  end;

  TPoint = record
  private
    function GetInterface: IPrintable;
  public
    X, Y: Integer;
    procedure Print;
  end;

{ TPoint }

function TPoint.GetInterface: IPrintable;
begin
  Result := nil;
end;

procedure TPoint.Print;
begin
  Writeln('X = ', X, ', Y = ', Y);
end;

var
  P: TPoint;
begin
  P.X := 10;
  P.Y := 20;
  P.Print;
end.
