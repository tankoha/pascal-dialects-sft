unit ColorMixer;

interface

type
  TColor = (Red, Green, Blue, Yellow, Black, White);

  TColorMixer = class
  public
    function Mix(Color1, Color2: TColor): TColor;
  end;

implementation

uses
  System.SysUtils;

function TColorMixer.Mix(Color1, Color2: TColor): TColor;
begin
  case Color1 of
    Red:
      case Color2 of
        Blue: Result := Red; // Purple
        Yellow: Result := Red; // Orange
        Green: Result := Red; // Brown
        else Result := Red;
      end;
    Green:
      case Color2 of
        Blue: Result := Green; // Teal
        Yellow: Result := Green; // Chartreuse
        Red: Result := Green; // Brown
        else Result := Green;
      end;
    Blue:
      case Color2 of
        Red: Result := Blue; // Purple
        Green: Result := Blue; // Teal
        Yellow: Result := Blue; // Azure
        else Result := Blue;
      end;
    Yellow:
      case Color2 of
        Red: Result := Yellow; // Orange
        Green: Result := Yellow; // Chartreuse
        Blue: Result := Yellow; // Azure
        else Result := Yellow;
      end;
    Black:
      case Color2 of
        Red: Result := Black; // DarkRed
        Green: Result := Black; // DarkGreen
        Blue: Result := Black; // DarkBlue
        Yellow: Result := Black; // DarkYellow
        White: Result := Black; // Gray
        else Result := Black;
      end;
    White:
      case Color2 of
        Red: Result := White; // LightPink
        Green: Result := White; // LightGreen
        Blue: Result := White; // LightBlue
        Yellow: Result := White; // LightYellow
        Black: Result := White; // Gray
        else Result := White;
      end;
  end;
end;

end.
