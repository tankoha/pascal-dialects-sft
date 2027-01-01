unit ErrorHandling;

interface

type
  TErrorCode = (ecNone, ecWarning, ecError, ecCritical, ecFatal);
  TErrorFlags = set of TErrorCode;

function IsCriticalError(Error: TErrorCode): Boolean;

implementation

function IsCriticalError(Error: TErrorCode): Boolean;
begin
  Result := Error in [ecCritical, ecFatal];
end;

end.
