program GenericStringProcessor;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Defaults;

type
  TStringFunction = reference to function(const S: string): string;

function ProcessString<T>(const Input: string; Func: TStringFunction): string;
begin
  Result := Func(Input);
end;

function AppendExclamation(const S: string): string;
begin
  Result := S + '!';
end;

var
  Input: string;
  UpperResult, ExclamationResult: string;
  UpperFunc: TStringFunction;
begin
  Input := 'Hello World';
  UpperFunc := function(const S: string): string
    begin
      Result := S.ToUpper;
    end;
  UpperResult := ProcessString(Input, UpperFunc);
  ExclamationResult := ProcessString(Input, AppendExclamation);
  Writeln(UpperResult);
  Writeln(ExclamationResult);
end.
