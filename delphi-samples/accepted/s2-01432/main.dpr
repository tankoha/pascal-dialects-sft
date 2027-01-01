program StateMachine;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TState = (sStart, sDigit, sLetter, sEnd);

var
  state: TState;
  input: string;
  i: Integer;
begin
  input := 'a1b2c3';
  state := sStart;
  Writeln('Start');
  for i := 1 to Length(input) do
  begin
    case state of
      sStart:
        begin
          if input[i] in ['0'..'9'] then
          begin
            state := sDigit;
            Writeln('Digit');
          end
          else if input[i] in ['a'..'z', 'A'..'Z'] then
          begin
            state := sLetter;
            Writeln('Letter');
          end;
        end;
      sDigit:
        begin
          if input[i] in ['a'..'z', 'A'..'Z'] then
          begin
            state := sLetter;
            Writeln('Letter');
          end;
        end;
      sLetter:
        begin
          if input[i] in ['0'..'9'] then
          begin
            state := sDigit;
            Writeln('Digit');
          end;
        end;
    end;
  end;
  state := sEnd;
  Writeln('End');
end.
