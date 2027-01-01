program GenericListOfStrings;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TStringFunc = function(const S: string): string;

  TProcessor = class
  public
    procedure Process(List: TList<string>; Func: TStringFunc);
  end;

procedure TProcessor.Process(List: TList<string>; Func: TStringFunc);
var
  I: Integer;
begin
  for I := 0 to List.Count - 1 do
    List[I] := Func(List[I]);
end;

var
  List: TList<string>;
  Processor: TProcessor;
  S: string;
begin
  List := TList<string>.Create;
  try
    List.Add('hello');
    List.Add('world');
    List.Add('test');

    Processor := TProcessor.Create;
    try
      Processor.Process(List, function(const S: string): string
        begin
          Result := S + '!';
        end);
      for S in List do
        WriteLn(S);
    finally
      Processor.Free;
    end;
  finally
    List.Free;
  end;
end.
