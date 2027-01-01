program StringProcessorDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  StringProcessor = class
  private
    FStrings: TList<string>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(const Value: string);
    function GetConcatenated(const Separator: string): string;
  end;

{ StringProcessor }

constructor StringProcessor.Create;
begin
  inherited;
  FStrings := TList<string>.Create;
end;

destructor StringProcessor.Destroy;
begin
  FStrings.Free;
  inherited;
end;

procedure StringProcessor.Add(const Value: string);
begin
  FStrings.Add(Value);
end;

function StringProcessor.GetConcatenated(const Separator: string): string;
var
  ResultString: string;
begin
  ResultString := '';
  for var i := 0 to FStrings.Count - 1 do
  begin
    if i > 0 then
      ResultString := ResultString + Separator;
    ResultString := ResultString + FStrings[i];
  end;
  Result := ResultString;
end;

var
  Processor: StringProcessor;
begin
  Processor := StringProcessor.Create;
  try
    Processor.Add('Hello');
    Processor.Add('World');
    Processor.Add('Delphi');
    Writeln(Processor.GetConcatenated(' '));
  finally
    Processor.Free;
  end;
end.
