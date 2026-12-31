program GenericColumns;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TColumn<T> = class
  private
    FTitle: string;
    FValues: TList<T>;
  public
    constructor Create(const Title: string);
    procedure Add(const Value: T);
    function Render: string; virtual;
    function ToText(const Value: T): string; virtual; abstract;
  end;

  TIntColumn = class(TColumn<Integer>)
  public
    function ToText(const Value: Integer): string; override;
  end;

  TNameColumn = class(TColumn<string>)
  public
    function ToText(const Value: string): string; override;
  end;

{ TColumn<T> }

constructor TColumn<T>.Create(const Title: string);
begin
  FTitle := Title;
  FValues := TList<T>.Create;
end;

procedure TColumn<T>.Add(const Value: T);
begin
  FValues.Add(Value);
end;

function TColumn<T>.Render: string;
var
  Texts: TList<string>;
  I: Integer;
begin
  Texts := TList<string>.Create;
  try
    for I := 0 to FValues.Count - 1 do
      Texts.Add(ToText(FValues[I]));
    Result := FTitle + ': ' + Texts[0];
    for I := 1 to Texts.Count - 1 do
      Result := Result + ', ' + Texts[I];
  finally
    Texts.Free;
  end;
end;

{ TIntColumn }

function TIntColumn.ToText(const Value: Integer): string;
begin
  Result := Value.ToString;
end;

{ TNameColumn }

function TNameColumn.ToText(const Value: string): string;
begin
  Result := Value.Uppercase[1] + Value.Substring(2).Lowercase;
end;

var
  Ages: TIntColumn;
  Names: TNameColumn;
begin
  Ages := TIntColumn.Create('Ages');
  Ages.Add(31);
  Ages.Add(7);
  Ages.Add(45);

  Names := TNameColumn.Create('Names');
  Names.Add('aNNa');
  Names.Add('BOB');
  Names.Add('eve');

  Writeln(Ages.Render);
  Writeln(Names.Render);
end.
