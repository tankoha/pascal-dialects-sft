program TestBox;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, BoxUnit;

var
  Box: TBox<Integer>;
  Increment: TFunction;
begin
  Increment := function(AValue: Integer): Integer begin Result := AValue + 1; end;
  Box := TBox<Integer>.Create(42);
  Box := Box.Apply(Increment);
  Writeln(Box.Value);
end.
