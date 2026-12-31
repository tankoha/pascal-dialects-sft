program MonthlySalesReport;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo;

type
  TDayOfWeek = (Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday);

var
  Sales: array[TDayOfWeek] of Integer = (1200, 1500, 1300, 1100, 1400, 900, 800);

begin
  Writeln('Monthly Sales Report');
  Writeln('--------------------');
  Writeln('Day       Sales');
  Writeln('--------------------');
  for var Day in Low(TDayOfWeek) to High(TDayOfWeek) do
    Writeln(GetEnumName(TypeInfo(TDayOfWeek), Ord(Day)):12, Sales[Day]:8);
end.
