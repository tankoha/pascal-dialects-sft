program CSVParserDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  ECSVParseException = class(Exception)
  public
    constructor Create(Line: Integer; const Msg: string);
  end;

  CSVParser = class
  public
    function Parse(const Line: string; out Fields: TStringList): Boolean;
  end;

{ ECSVParseException }

constructor ECSVParseException.Create(Line: Integer; const Msg: string);
begin
  inherited Create(Msg);
  // Store line number in the exception message
  Message := Format('Line %d: %s', [Line, Msg]);
end;

{ CSVParser }

function CSVParser.Parse(const Line: string; out Fields: TStringList): Boolean;
var
  InQuote: Boolean;
  CurrentField: string;
  I: Integer;
begin
  Result := False;
  Fields := TStringList.Create;
  try
    InQuote := False;
    CurrentField := '';
    for I := 1 to Length(Line) do
    begin
      case Line[I] of
        '"':
          begin
            if InQuote then
            begin
              // End of quoted field (skip the quote)
              InQuote := False;
            end
            else
            begin
              // Start of quoted field
              InQuote := True;
            end;
          end;
        ',':
          begin
            if InQuote then
            begin
              // Comma inside quotes is part of the field
              CurrentField := CurrentField + ',';
            end
            else
            begin
              // End of field
              Fields.Add(CurrentField);
              CurrentField := '';
            end;
          end;
        else
          CurrentField := CurrentField + Line[I];
      end;
    end;
    // Add the last field
    Fields.Add(CurrentField);

    // Check for unbalanced quotes
    if InQuote then
    begin
      raise ECSVParseException.Create(1, 'Unbalanced quotes');
    end;

    Result := True;
  except
    on E: ECSVParseException do
    begin
      Writeln('Error: ', E.Message);
      Fields.Free;
      Result := False;
    end;
  end;
end;

var
  Parser: CSVParser;
  Fields: TStringList;
  I: Integer;
begin
  Parser := CSVParser.Create;
  try
    // Test case 1: Normal CSV line
    if Parser.Parse('"Hello","World","Delphi"', Fields) then
    begin
      for I := 0 to Fields.Count - 1 do
        Writeln('Field ', I, ': ', Fields[I]);
    end;

    Writeln;

    // Test case 2: Unbalanced quotes (should raise exception)
    if Parser.Parse('"Hello","World','Delphi"', Fields) then
    begin
      for I := 0 to Fields.Count - 1 do
        Writeln('Field ', I, ': ', Fields[I]);
    end;
  finally
    Parser.Free;
  end;
end.
