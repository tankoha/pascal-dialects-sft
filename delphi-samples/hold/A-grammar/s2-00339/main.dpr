program TestSafeOperation;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, ErrorHandling;

type
  TDivide = reference to procedure(out Result: Double; A, B: Integer);

var
  Handler: IErrorHandler;
  SafeOp: SafeOperation<Double>;
begin
  Handler := LogErrorHandler.Create;
  SafeOp := SafeOperation<Double>.Create(Handler);

  SafeOp.Execute(procedure(var R: Double)
    begin
      R := 10 / 0;
    end);
  SafeOp.Execute(procedure(var R: Double)
    begin
      R := 10 / 2;
    end);

  Handler := nil;
  SafeOp := nil;
end.
