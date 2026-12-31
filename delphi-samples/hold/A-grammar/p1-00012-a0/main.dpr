program TextFormatting;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Generics.Collections, System.Types;

type
  TTextStyle = (Bold, Italic, Underline);
  TTextStyles = set of TTextStyle;

  TText = record
    Text: string;
    Styles: TTextStyles;
  end;

class function TText.Create(Text: string; Styles: TTextStyles): TText;
begin
  Result.Text := Text;
  Result.Styles := Styles;
end;

class procedure TText.ApplyStyle(Text: TText; Style: TTextStyle);
begin
  Text.Styles := Text.Styles + [Style];
end;

class function TText.FormatText(Text: TText): string;
var
  ResultStr: string;
begin
  ResultStr := Text.Text;
  if Bold in Text.Styles then
    ResultStr := '**' + ResultStr + '**';
  if Italic in Text.Styles then
    ResultStr := '//' + ResultStr + '//';
  if Underline in Text.Styles then
    ResultStr := '__' + ResultStr + '__';
  Result := ResultStr;
end;

var
  Text: TText;
begin
  Text := TText.Create('Hello, World!', [Bold, Italic]);
  TText.ApplyStyle(Text, Underline);
  WriteLn(TText.FormatText(Text));
end.
