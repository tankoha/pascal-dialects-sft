program NumberParserTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, NumberParser;

var
  input: string;
begin
  try
    input := '42';
    Writeln('Parsing "', input, '": ', ParseInteger(input));

    input := '-123';
    Writeln('Parsing "', input, '": ', ParseInteger(input));

    input := 'abc';
    try
      Writeln('Parsing "', input, '": ', ParseInteger(input));
    except
      on E: TInvalidNumberException do
        Writeln('Parsing "', input, '": Invalid number');
    end;
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
