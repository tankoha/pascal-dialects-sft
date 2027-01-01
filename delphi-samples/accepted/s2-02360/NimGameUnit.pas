unit NimGameUnit;

interface

uses
  System.SysUtils, System.Classes;

type
  NimGame = class
  private
    FStacks: array[1..3] of Integer;
  public
    constructor Create(a, b, c: Integer);
    procedure PlayTurn(pile, count: Integer);
    function GetStacks: TArray<Integer>;
  end;

implementation

{ NimGame }

constructor NimGame.Create(a, b, c: Integer);
begin
  FStacks[1] := a;
  FStacks[2] := b;
  FStacks[3] := c;
end;

procedure NimGame.PlayTurn(pile, count: Integer);
begin
  if (pile > 0) and (pile <= 3) and (count > 0) and (count <= FStacks[pile]) then
    FStacks[pile] := FStacks[pile] - count;
end;

function NimGame.GetStacks: TArray<Integer>;
var
  ResultArray: TArray<Integer>;
begin
  SetLength(ResultArray, 3);
  ResultArray[0] := FStacks[1];
  ResultArray[1] := FStacks[2];
  ResultArray[2] := FStacks[3];
  Result := ResultArray;
end;

end.
