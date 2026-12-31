program ExceptionHandling;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  CustomException = class(Exception);
  InvalidInputException = class(CustomException);

var
  Input: string;
begin
  Input := 'This is an error message.';
  try
    if Pos('error', Input) > 0 then
      raise InvalidInputException.Create('Invalid input contains "error"')
    else
      Writeln(UpperCase(Input));
  except
    on E: InvalidInputException do
      Writeln('Error: ', E.Message);
  end;
end.
