program TextReverse;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes;

type
  TextTransformer = class(TObject)
  public
    function Transform(S: string): string; virtual;
  end;

{ TextTransformer }

function TextTransformer.Transform(S: string): string;
begin
  Result := '';
  for var i := Length(S) downto 1 do
    Result := Result + S[i];
end;

var
  Transformer: TextTransformer;
  Original, Reversed: string;
begin
  Transformer := TextTransformer.Create;
  try
    Original := 'Hello, World!';
    Reversed := Transformer.Transform(Original);
    Writeln('Original: ', Original);
    Writeln('Reversed: ', Reversed);
  finally
    Transformer.Free;
  end;
end.
