program CardValidator;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TCardSuit = (csSpades, csHearts, csDiamonds, csClubs);

  TCard = record
    Number: Integer;
    Suit: TCardSuit;
  end;

  TCardValidator = class
  public
    class function ValidateCards(const Cards: array of TCard): Boolean;
  end;

class function TCardValidator.ValidateCards(const Cards: array of TCard): Boolean;
var
  i: Integer;
begin
  for i := 0 to High(Cards) do
  begin
    if (Cards[i].Number < 1) or (Cards[i].Number > 13) then
      raise Exception.Create('Invalid card number: ' + IntToStr(Cards[i].Number));
    if (Cards[i].Suit < Low(TCardSuit)) or (Cards[i].Suit > High(TCardSuit)) then
      raise Exception.Create('Invalid card suit');
  end;
  Result := True;
end;

var
  ValidCards: array[0..1] of TCard;
  InvalidCards: array[0..1] of TCard;
begin
  ValidCards[0].Number := 10; ValidCards[0].Suit := csSpades;
  ValidCards[1].Number := 5; ValidCards[1].Suit := csHearts;

  InvalidCards[0].Number := 15; InvalidCards[0].Suit := csSpades;
  InvalidCards[1].Number := 3; InvalidCards[1].Suit := csDiamonds;

  try
    Writeln('Testing valid cards...');
    if TCardValidator.ValidateCards(ValidCards) then
      Writeln('Valid cards: OK');
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;

  try
    Writeln('Testing invalid cards...');
    if TCardValidator.ValidateCards(InvalidCards) then
      Writeln('Invalid cards: OK');
  except
    on E: Exception do
      Writeln('Error: ', E.Message);
  end;
end.
