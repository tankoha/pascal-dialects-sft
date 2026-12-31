program ColumnRender;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.StrUtils;

type
  TColumn<T> = class
  private
    FTitle: string;
    FValues: TList<T>;
  public
    constructor Create(ATitle: string);
    destructor Destroy; override;
    function ToText(const AValue: T): string; virtual; abstract;
    function Render: string;
  end;

  TIntColumn = class(TColumn<Integer>)
  public
    function ToText(const AValue: Integer): string; override;
  end;

  TNameColumn = class(TColumn<string>)
  public
    function ToText(const AValue: string): string; override;
  end;

{ TColumn<T> }

constructor TColumn<T>.Create(ATitle: string);
begin
  FTitle := ATitle;
  FValues := TList<T>.Create;
end;

destructor TColumn<T>.Destroy;
begin
  FValues.Free;
  inherited;
end;

function TColumn<T>.Render: string;
var
  Texts: TList<string>;
  Text: string;
begin
  Texts := TList<string>.Create;
  try
    for var V in FValues do
    begin
      Text := ToText(V);
      Texts.Add(Text);
    end;
    Result := FTitle + ': ' + String.Join(', ', Texts.ToArray);
  finally
    Texts.Free;
  end;
end;

{ TIntColumn }

function TIntColumn.ToText(const AValue: Integer): string;
begin
  Result := AValue.ToString;
end;

{ TNameColumn }

function TNameColumn.ToText(const AValue: string): string;
begin
  Result := AValue[1].ToUpper + AValue.Substring(2).ToLower;
end;

var
  Ages: TIntColumn;
  Names: TNameColumn;
begin
  Ages := TIntColumn.Create('Ages');
  try
    Ages.FValues.Add(31);
    Ages.FValues.Add(7);
    Ages.FValues.Add(45);
    Writeln(Ages.Render);
  finally
    Ages.Free;
  end;

  Names := TNameColumn.Create('Names');
  try
    Names.FValues.Add('aNNa');
    Names.FValues.Add('BOB');
    Names.FValues.Add('eve');
    Writeln(Names.Render);
  finally
    Names.Free;
  end;
end.
