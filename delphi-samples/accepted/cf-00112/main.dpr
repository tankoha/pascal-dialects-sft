program SettingParser;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TSetting<T> = class
  private
    FName: string;
    FValue: T;
  public
    property Name: string read FName write FName;
    property Value: T read FValue write FValue;
  end;

var
  SettingsText: string;
  SettingPairs: TArray<string>;
  SettingPair: string;
  NameValue: TArray<string>;
  Name: string;
  Value: string;
  Number: Integer;
  S: TSetting<Integer>;
  S2: TSetting<string>;
  Sum: Integer;
begin
  SettingsText := 'width=40;height=25;title=Main;depth=x';
  SettingPairs := SettingsText.Split([';']);
  Sum := 0;

  for SettingPair in SettingPairs do
  begin
    NameValue := SettingPair.Split(['=']);
    if Length(NameValue) = 2 then
    begin
      Name := NameValue[0];
      Value := NameValue[1];

      if TryStrToInt(Value, Number) then
      begin
        S := TSetting<Integer>.Create;
        S.Name := Name;
        S.Value := Number;
        Writeln(Name, ': number ', S.Value);
        Sum := Sum + Number;
        S.Free;
      end
      else
      begin
        S2 := TSetting<string>.Create;
        S2.Name := Name;
        S2.Value := Value;
        Writeln(Name, ': text ', S2.Value);
        S2.Free;
      end;
    end;
  end;

  Writeln('Sum of numbers: ', Sum);
end.
