program FarthestPoint;
{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  ENoPoints = class(Exception);
  TPlace = record
    X, Y: Integer;
  end;

  TGeo = class
  public
    type
      TNorm<T> = function(const P: T): Integer;

    class function Farthest<T>(const Items: array of T; Norm: TNorm<T>): Integer;
  end;

class function TGeo.Farthest<T>(const Items: array of T; Norm: TNorm<T>): Integer;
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

const
  Places: array[0..2] of TPlace = ((X: 1; Y: 2), (X: -3; Y: 4), (X: 4; Y: 1));
  Numbers: array[0..2] of Integer = (3, -8, 5);
var
  Empty: array of Integer;
begin
  WriteLn('Place ', TGeo.Farthest<TPlace>(Places, PlaceNorm));
  WriteLn('Number ', TGeo.Farthest<Integer>(Numbers, NumberNorm));
  Empty := nil;
  try
    WriteLn(TGeo.Farthest<Integer>(Empty, NumberNorm));
  except
    on E: ENoPoints do
      WriteLn('Error: ', E.Message);
  end;
end.
