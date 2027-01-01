program TestApplyProgram;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, TestApply;

var
  result: Integer;
begin
  result := Apply(function: Integer begin Result := 5 * 3; end);
  Writeln(result);
end.
