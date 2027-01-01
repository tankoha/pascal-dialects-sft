program GradientDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TColor = record
    Red, Green, Blue: Integer;
    function ToString: string;
  end;

  TGradient = class(TObject)
  private
    FColors: TList<TColor>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddColor(const C: TColor);
    procedure PrintGradient;
  end;

{ TColor }

function TColor.ToString: string;
begin
  Result := 'RGB(' + IntToStr(Red) + ', ' + IntToStr(Green) + ', ' + IntToStr(Blue) + ')';
end;

{ TGradient }

constructor TGradient.Create;
begin
  FColors := TList<TColor>.Create;
end;

destructor TGradient.Destroy;
begin
  FColors.Free;
  inherited;
end;

procedure TGradient.AddColor(const C: TColor);
begin
  FColors.Add(C);
end;

procedure TGradient.PrintGradient;
begin
  for var C in FColors do
    Writeln(C.ToString);
end;

var
  Gradient: TGradient;
  C: TColor;
begin
  Gradient := TGradient.Create;
  try
    C.Red := 255; C.Green := 0; C.Blue := 0; Gradient.AddColor(C);
    C.Red := 0; C.Green := 255; C.Blue := 0; Gradient.AddColor(C);
    C.Red := 0; C.Green := 0; C.Blue := 255; Gradient.AddColor(C);
    Gradient.PrintGradient;
  finally
    Gradient.Free;
  end;
end.
