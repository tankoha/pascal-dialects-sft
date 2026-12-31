unit NumberParser;

interface

uses
  System.SysUtils;

type
  TInvalidNumberException = class(Exception)
  end;

  TParseState = (psStart, psDigit, psSign, psInvalid);

function ParseInteger(const S: string): Integer;

implementation

function ParseInteger(const S: string): Integer;
var
  state: TParseState;
  i: Integer;
  sign: Integer;
begin
  state := psStart;
  sign := 1;
  Result := 0;
  i := 1;
  while i <= Length(S) do
  begin
    case state of
      psStart:
        begin
          if S[i] = '+' then
          begin
            state := psSign;
            sign := 1;
          end
          else if S[i] = '-' then
          begin
            state := psSign;
            sign := -1;
          end
          else if S[i] in ['0'..'9'] then
          begin
            state := psDigit;
            Result := Result * 10 + (Ord(S[i]) - Ord('0'));
          end
          else
            state := psInvalid;
        end;
      psSign:
        begin
          if S[i] in ['0'..'9'] then
          begin
            state := psDigit;
            Result := Ord(S[i]) - Ord('0');
          end
          else
            state := psInvalid;
        end;
      psDigit:
        begin
          if S[i] in ['0'..'9'] then
            Result := Result * 10 + (Ord(S[i]) - Ord('0'))
          else
            state := psInvalid;
        end;
      psInvalid:
        raise TInvalidNumberException.Create('Invalid number format');
    end;
    if state = psInvalid then
      raise TInvalidNumberException.Create('Invalid number format');
    Inc(i);
  end;
  Result := Result * sign;
end;

end.
