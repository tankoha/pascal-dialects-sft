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

function CreateText(AText: string; AStyles: TTextStyles): TText;
begin
  Result.Text := AText;
  Result.Styles := AStyles;
end;

procedure ApplyStyle(var Text: TText; Style: TTextStyle);
begin
  Text.Styles := Text.Styles + [Style];
end;

function FormatText(Text: TText): string;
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
  Text := CreateText('Hello, World!', [Bold, Italic]);
  ApplyStyle(Text, Underline);
  WriteLn(FormatText(Text));
end.
