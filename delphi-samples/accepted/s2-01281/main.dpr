program TextReport;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  ReportItem = class
  public
    function ToText: string; virtual;
  end;

  Header = class(ReportItem)
  public
    function ToText: string; override;
  end;

  Body = class(ReportItem)
  public
    function ToText: string; override;
  end;

{ ReportItem }

function ReportItem.ToText: string;
begin
  Result := 'Generic report item';
end;

{ Header }

function Header.ToText: string;
begin
  Result := 'This is the Header'.ToUpper;
end;

{ Body }

function Body.ToText: string;
begin
  Result := 'This is the Body';
end;

var
  items: TList<ReportItem>;
  item: ReportItem;
begin
  items := TList<ReportItem>.Create;
  try
    items.Add(Header.Create);
    items.Add(Body.Create);

    for var i := 0 to items.Count - 1 do
    begin
      item := items[i];
      try
        Writeln(item.ToText);
      finally
        item.Free;
      end;
    end;
  finally
    items.Free;
  end;
end.
