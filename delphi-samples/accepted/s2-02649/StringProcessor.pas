unit StringProcessor;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  TStringTransformer = reference to function(const S: string): string;

  TStringProcessor<T> = class
  public
    function Process(const Input: T; const Transformer: TStringTransformer): T; virtual;
  end;

  TStringUppercase = class(TStringProcessor<string>)
  public
    function Process(const Input: string; const Transformer: TStringTransformer): string; override;
  end;

implementation

{ TStringProcessor<T> }

function TStringProcessor<T>.Process(const Input: T; const Transformer: TStringTransformer): T;
begin
  Result := Transformer(Input);
end;

{ TStringUppercase }

function TStringUppercase.Process(const Input: string; const Transformer: TStringTransformer): string;
begin
  Result := Transformer(Input);
end;

end.
