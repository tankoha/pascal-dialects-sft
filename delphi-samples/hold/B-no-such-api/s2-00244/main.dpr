program RockPaperScissors;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Math, System.TypInfo;

type
  TChoice = (Rock, Paper, Scissors);

function DetermineWinner<T>(UserChoice, ComputerChoice: T): string;
var
  UserIndex, ComputerIndex: Integer;
begin
  UserIndex := Ord(UserChoice);
  ComputerIndex := Ord(ComputerChoice);
  if UserIndex = ComputerIndex then
    Result := 'It''s a tie!'
  else if (UserIndex + 1) mod 3 = ComputerIndex then
    Result := 'You win!'
  else
    Result := 'Computer wins!';
end;

var
  UserChoice: TChoice;
  ComputerChoice: TChoice;
begin
  UserChoice := Rock;

  Randomize(42); // Fixed seed for deterministic output
  ComputerChoice := TChoice(Random(3));

  Writeln('Player chose: ', GetEnumName(TypeInfo(TChoice), Ord(UserChoice)));
  Writeln('Computer chose: ', GetEnumName(TypeInfo(TChoice), Ord(ComputerChoice)));
  Writeln(DetermineWinner<TChoice>(UserChoice, ComputerChoice));
end.
