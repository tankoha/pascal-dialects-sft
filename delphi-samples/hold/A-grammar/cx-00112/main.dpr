program SettingsParser;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TSetting<T> = class
  private
    FName: string;
    FValue: T;
  public
    property Name: string read FName write FName;
    property Value: T read FValue write FValue;
    constructor Create(const AName: string; const AValue: T);
  end;

  TSettingList = TList<TSetting<>>;

constructor TSetting<T>.Create(const AName: string; const AValue: T);
begin
  FName := AName;
  FValue := AValue;
end;

var
  SettingsText: string;
  Pairs: TArray<string>;
  Setting: string;
  KeyValue: TArray<string>;
  Settings: TSettingList;
  Sum: Integer;
  i: Integer;
begin
  SettingsText := 'width=40;height=25;title=Main;depth=x';
  Pairs := SettingsText.Split([';']);
  Settings := TSettingList.Create;
  try
    for Setting in Pairs do
    begin
      KeyValue := Setting.Split(['=']);
      if Length(KeyValue) = 2 then
      begin
        if TryStrToInt(KeyValue[1], Sum) then
          Settings.Add(TSetting<Integer>.Create(KeyValue[0], Sum))
        else
          Settings.Add(TSetting<string>.Create(KeyValue[0], KeyValue[1]));
      end;
    end;

    Sum := 0;
    for i := 0 to Settings.Count - 1 do
    begin
      if Settings[i] is TSetting<Integer> then
      begin
        Writeln(Settings[i].Name, ': number ', TSetting<Integer>(Settings[i]).Value);
        Sum := Sum + TSetting<Integer>(Settings[i]).Value;
      end
      else
        Writeln(Settings[i].Name, ': text ', TSetting<string>(Settings[i]).Value);
    end;
    Writeln('Sum of numbers: ', Sum);
  finally
    Settings.Free;
  end;
end.
