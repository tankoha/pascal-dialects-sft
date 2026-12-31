program TopThreeCountries;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  ICountry = interface
    function GetName: string;
    function GetPopulation: Int64;
    function FormatPopulation: string;
  end;

  TCountry = record
  private
    FName: string;
    FPopulation: Int64;
  public
    constructor Create(Name: string; Population: Int64);
    function GetName: string;
    function GetPopulation: Int64;
    function FormatPopulation: string;
  end;

{ TCountry }

constructor TCountry.Create(Name: string; Population: Int64);
begin
  FName := Name;
  FPopulation := Population;
end;

function TCountry.GetName: string;
begin
  Result := FName;
end;

function TCountry.GetPopulation: Int64;
begin
  Result := FPopulation;
end;

function TCountry.FormatPopulation: string;
var
  s: string;
  len: Integer;
  i: Integer;
begin
  s := IntToStr(FPopulation);
  Result := '';
  len := Length(s);
  i := len - 3;
  while i > 0 do
  begin
    Result := ',' + Copy(s, i, 3) + Result;
    i := i - 3;
  end;
  Result := Copy(s, 1, i + 3) + Result;
end;

var
  countries: TList<ICountry>;
  country: ICountry;
begin
  countries := TList<ICountry>.Create;
  try
    countries.Add(TCountry.Create('USA', 331002651));
    countries.Add(TCountry.Create('China', 1439323776));
    countries.Add(TCountry.Create('India', 1380004385));
    countries.Add(TCountry.Create('Indonesia', 273523615));
    countries.Add(TCountry.Create('Pakistan', 220892340));

    countries.Sort(TComparer<ICountry>.Construct(
      function(const A, B: ICountry): Integer
      begin
        if A.GetPopulation > B.GetPopulation then
          Result := -1
        else if A.GetPopulation < B.GetPopulation then
          Result := 1
        else
          Result := 0;
      end));

    for var i := 0 to Min(2, countries.Count - 1) do
    begin
      country := countries[i];
      try
        Writeln(country.GetName);
        Writeln(country.FormatPopulation);
      finally
        country := nil;
      end;
    end;
  finally
    countries.Free;
  end;
end.
