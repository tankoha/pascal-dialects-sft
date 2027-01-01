program ErrorHandlingTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, ErrorHandling;

var
  Errors: TErrorFlags;
begin
  Errors := [ecWarning, ecError, ecCritical, ecFatal];
  for var Code in TErrorCode do
    if IsCriticalError(Code) and (Code in Errors) then
      Writeln(Code);
end.
