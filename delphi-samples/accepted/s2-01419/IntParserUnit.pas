unit IntParserUnit;

interface

uses
  System.SysUtils, System.Classes;

type
  IParsable = interface
    function Parse(const Text: string): Boolean;
  end;

  IntParser = class(TInterfacedObject, IParsable)
  public
    function Parse(const Text: string): Boolean;
  end;

implementation

{ IntParser }

function IntParser.Parse(const Text: string): Boolean;
var
  Value: Integer;
begin
  Result := TryStrToInt(Text, Value);
end;

end.
