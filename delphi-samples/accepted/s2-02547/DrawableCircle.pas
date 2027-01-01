unit DrawableCircle;

interface

uses
  System.SysUtils, System.Classes;

type
  IDrawable = interface
    procedure Draw(const Text: string);
  end;

  Circle = class(TInterfacedObject, IDrawable)
  private
    FRadius: Integer;
  public
    constructor Create(Radius: Integer);
    procedure Draw(const Text: string);
    property Radius: Integer read FRadius;
  end;

implementation

{ Circle }

constructor Circle.Create(Radius: Integer);
begin
  FRadius := Radius;
end;

procedure Circle.Draw(const Text: string);
begin
  // Will be overridden by the test program
  Writeln('Circle with radius ', FRadius, ': Drawing ''', Text, '''');
end;

end.
