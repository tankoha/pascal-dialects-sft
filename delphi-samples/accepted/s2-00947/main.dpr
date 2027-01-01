program DayOfWeekCalculator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo;

type
  TDayOfWeek = (Saturday, Sunday, Monday, Tuesday, Wednesday, Thursday, Friday);

var
  year, month, day: Integer;
  dayOfWeek: TDayOfWeek;
begin
  // 例として2023年10月15日を計算
  year := 2023;
  month := 10;
  day := 15;

  // Zellerの公式を使用して曜日の計算
  var q := day;
  var m := month;
  var K := year mod 100;
  var J := year div 100;

  // 1月と2月は前年の13月と14月として扱う
  if month < 3 then
  begin
    m := m + 12;
    J := J - 1;
  end;

  var h := (q + (13 * (m + 1)) div 5 + K + (K div 4) + (J div 4) + 5 * J) mod 7;

  // 曜日のインデックスを変換
  case h of
    0: dayOfWeek := Saturday;
    1: dayOfWeek := Sunday;
    2: dayOfWeek := Monday;
    3: dayOfWeek := Tuesday;
    4: dayOfWeek := Wednesday;
    5: dayOfWeek := Thursday;
    6: dayOfWeek := Friday;
  end;

  // 結果を出力
  WriteLn('Year: ', year);
  WriteLn('Month: ', month);
  WriteLn('Day: ', day);
  WriteLn('Day of Week: ', GetEnumName(TypeInfo(TDayOfWeek), Ord(dayOfWeek)));
end.
