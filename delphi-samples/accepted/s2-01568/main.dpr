program RecordProcessor;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TPerson = record
    Name: string;
    Age: Integer;
  end;

  TFormatFunc = reference to function(const P: TPerson): string;

  TDataProcessor = class
  public
    procedure Process(const Persons: array of TPerson; const FormatFunc: TFormatFunc);
  end;

procedure TDataProcessor.Process(const Persons: array of TPerson; const FormatFunc: TFormatFunc);
var
  i: Integer;
begin
  for i := Low(Persons) to High(Persons) do
    Writeln(FormatFunc(Persons[i]));
end;

var
  Processor: TDataProcessor;
  People: array of TPerson;
  FormatPerson: TFormatFunc;
begin
  Processor := TDataProcessor.Create;
  try
    SetLength(People, 2);
    People[0].Name := 'Alice'; People[0].Age := 30;
    People[1].Name := 'Bob'; People[1].Age := 25;

    FormatPerson := function(const P: TPerson): string
    begin
      Result := P.Name + ': ' + IntToStr(P.Age) + ' years';
    end;

    Processor.Process(People, FormatPerson);
  finally
    Processor.Free;
  end;
end.
