program FarthestPoint;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  ENoPoints = class(Exception);
  TPlace = record
    X, Y: Integer;
  end;

  TNorm<T> = reference to function(const P: T): Integer;
  TGeo = class
  public
    class function Farthest<T>(const Items: TArray<T>; Norm: TNorm<T>): Integer;
  end;

{ TGeo }

class function TGeo.Farthest<T>(const Items: TArray<T>; Norm: TNorm<T>): Integer;
var
  I: Integer;
begin
  if Length(Items) = 0 then
    raise ENoPoints.Create('no points');
  Result := 0;
  for I := 1 to High(Items) do
    if Norm(Items[I]) > Norm(Items[Result]) then
      Result := I;
end;

function PlaceNorm(const P: TPlace): Integer;
begin
  Result := P.X * P.X + P.Y * P.Y;
end;

function NumberNorm(const N: Integer): Integer;
begin
  Result := Abs(N);
end;

var
  PlacesArr: TArray<TPlace>;
  NumbersArr: TArray<Integer>;
  Empty: TArray<Integer>;
  P: TPlace;
begin
  PlacesArr := TArray<TPlace>.Create(3);
  P.X := 1; P.Y := 2; PlacesArr[0] := P;
  P.X := -3; P.Y := 4; PlacesArr[1] := P;
  P.X := 4; P.Y := 1; PlacesArr[2] := P;

  NumbersArr := TArray<Integer>.Create(3);
  NumbersArr[0] := 3;
  NumbersArr[1] := -8;
  NumbersArr[2] := 5;

  WriteLn('Place ', TGeo.Farthest<TPlace>(PlacesArr, @PlaceNorm));
  WriteLn('Number ', TGeo.Farthest<Integer>(NumbersArr, @NumberNorm));
  Empty := nil;
  try
    WriteLn(TGeo.Farthest<Integer>(Empty, @NumberNorm));
  except
    on E: ENoPoints do
      WriteLn('Error: ', E.Message);
  end;
end.
