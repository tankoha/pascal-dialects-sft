program ZooManagement;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  AnimalType = (atLion, atTiger, atBear);

function AnimalTypeToString(A: AnimalType): string;
begin
  case A of
    atLion: Result := 'Lion';
    atTiger: Result := 'Tiger';
    atBear: Result := 'Bear';
  end;
end;

var
  Zoo: set of AnimalType;
  Command: string;
  Animal: AnimalType;

begin
  Zoo := [];
  Command := 'add lion';
  Animal := atLion;

  Zoo := Zoo + [Animal];

  Command := 'add tiger';
  Animal := atTiger;

  Zoo := Zoo + [Animal];

  Command := 'remove lion';
  Animal := atLion;

  Zoo := Zoo - [Animal];

  Writeln('Current animals in the zoo:');
  for Animal in Zoo do
  begin
    Writeln(AnimalTypeToString(Animal));
  end;
end.
