program IntegerContainerDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TIntegerContainer = class
  private
    FItems: TList<Integer>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(Item: Integer);
    function Sum: Integer;
    procedure PrintSum;
  end;

{ TIntegerContainer }

constructor TIntegerContainer.Create;
begin
  FItems := TList<Integer>.Create;
end;

destructor TIntegerContainer.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure TIntegerContainer.Add(Item: Integer);
begin
  FItems.Add(Item);
end;

function TIntegerContainer.Sum: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to FItems.Count - 1 do
    Result := Result + FItems[I];
end;

procedure TIntegerContainer.PrintSum;
begin
  WriteLn('Sum: ', Sum);
end;

var
  Container: TIntegerContainer;
begin
  Container := TIntegerContainer.Create;
  try
    Container.Add(10);
    Container.Add(20);
    Container.Add(30);
    Container.PrintSum;
  finally
    Container.Free;
  end;
end.
