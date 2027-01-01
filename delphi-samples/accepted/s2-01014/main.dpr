program PointListTest;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  TPoint = record
    X, Y: Integer;
  end;

  TPointList = class
  public
    Points: TList<TPoint>;
    constructor Create;
    destructor Destroy; override;
    procedure AddPoint(const P: TPoint);
    procedure PrintPoints;
    function Find(X, Y: Integer): Integer;
  end;

{ TPointList }

constructor TPointList.Create;
begin
  Points := TList<TPoint>.Create;
end;

destructor TPointList.Destroy;
begin
  Points.Free;
  inherited;
end;

procedure TPointList.AddPoint(const P: TPoint);
begin
  Points.Add(P);
end;

procedure TPointList.PrintPoints;
var
  P: TPoint;
begin
  for P in Points do
    WriteLn('(', P.X, ', ', P.Y, ')');
end;

function TPointList.Find(X, Y: Integer): Integer;
var
  P: TPoint;
  i: Integer;
begin
  Result := -1;
  for i := 0 to Points.Count - 1 do
  begin
    P := Points[i];
    if (P.X = X) and (P.Y = Y) then
    begin
      Result := i;
      Exit;
    end;
  end;
end;

var
  List: TPointList;
  P1, P2, P3: TPoint;
begin
  List := TPointList.Create;
  try
    P1.X := 1; P1.Y := 2; List.AddPoint(P1);
    P2.X := 3; P2.Y := 4; List.AddPoint(P2);
    P3.X := 5; P3.Y := 6; List.AddPoint(P3);
    List.PrintPoints;
    Writeln('Index of (3,4):', List.Find(3, 4));
    Writeln('Index of (7,8):', List.Find(7, 8));
  finally
    List.Free;
  end;
end.
