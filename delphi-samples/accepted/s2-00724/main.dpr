program StringBox;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TBox = record
  private
    FValue: string;
  public
    constructor Create(Value: string);
    function ToString: string;
  end;

{ TBox }

constructor TBox.Create(Value: string);
begin
  FValue := Value;
end;

function TBox.ToString: string;
begin
  Result := 'Box(' + FValue + ')';
end;

var
  Box: TBox;
begin
  Box := TBox.Create('Hello');
  Writeln(Box.ToString);
end.
