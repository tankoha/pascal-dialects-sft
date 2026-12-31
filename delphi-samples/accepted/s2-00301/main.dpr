program ReverseStringList;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TStringListManager = class
  private
    FStrings: TList<string>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddString(const Value: string);
    procedure PrintReverse;
  end;

{ TStringListManager }

constructor TStringListManager.Create;
begin
  FStrings := TList<string>.Create;
end;

destructor TStringListManager.Destroy;
begin
  FStrings.Free;
  inherited;
end;

procedure TStringListManager.AddString(const Value: string);
begin
  FStrings.Add(Value);
end;

procedure TStringListManager.PrintReverse;
var
  i: Integer;
begin
  for i := FStrings.Count - 1 downto 0 do
    Writeln(FStrings[i]);
end;

var
  Manager: TStringListManager;
begin
  Manager := TStringListManager.Create;
  try
    Manager.AddString('hello');
    Manager.AddString('world');
    Manager.AddString('Delphi');
    Manager.PrintReverse;
  finally
    Manager.Free;
  end;
end.
