program ScoreReport;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.TypInfo;

type
  TScoreCategory = (Low, Medium, High);

var
  Name: string;
  Score: Integer;
  Category: TScoreCategory;
begin
  Name := 'Alice'; Score := 45;
  if Score < 50 then
    Category := Low
  else if Score < 80 then
    Category := Medium
  else
    Category := High;

  Writeln(Format('Name: %s, Score: %d, Category: %s',
    [Name, Score, GetEnumName(TypeInfo(TScoreCategory), Ord(Category))]));

  Name := 'Bob'; Score := 72;
  if Score < 50 then
    Category := Low
  else if Score < 80 then
    Category := Medium
  else
    Category := High;

  Writeln(Format('Name: %s, Score: %d, Category: %s',
    [Name, Score, GetEnumName(TypeInfo(TScoreCategory), Ord(Category))]));

  Name := 'Charlie'; Score := 90;
  if Score < 50 then
    Category := Low
  else if Score < 80 then
    Category := Medium
  else
    Category := High;

  Writeln(Format('Name: %s, Score: %d, Category: %s',
    [Name, Score, GetEnumName(TypeInfo(TScoreCategory), Ord(Category))]));
end.
