program TextReport;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections;

type
  ITextProcessor = interface
    ['{00000000-0000-0000-0000-000000000000}']
    procedure Process(const Text: string);
    function GetResult: string;
  end;

  TTextProcessor = class(TInterfacedObject, ITextProcessor)
  private
    FCount: Integer;
    FTotalLength: Integer;
  public
    procedure Process(const Text: string);
    function GetResult: string;
  end;

procedure TTextProcessor.Process(const Text: string);
begin
  if Text = '' then
    raise Exception.Create('Empty text not allowed');
  Inc(FCount);
  FTotalLength := FTotalLength + Length(Text);
end;

function TTextProcessor.GetResult: string;
begin
  Result := Format('Processed %d texts with total length %d', [FCount, FTotalLength]);
end;

var
  Processor: ITextProcessor;
  Texts: TList<string>;
  Text: string;
begin
  Texts := TList<string>.Create;
  try
    Texts.Add('Hello');
    Texts.Add('World');
    Texts.Add('Free Pascal');

    Processor := TTextProcessor.Create;
    try
      for Text in Texts do
        Processor.Process(Text);
      Writeln(Processor.GetResult);
    except
      on E: Exception do
        Writeln('Error: ', E.Message);
    end;
  finally
    Texts.Free;
  end;
end.
