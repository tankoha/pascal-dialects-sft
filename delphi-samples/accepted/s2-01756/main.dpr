program StatisticsDemo;
{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections;

type
  Statistics<T> = class
  public
    class function Sum(const Values: TList<T>): T;
    class function Average(const Values: TList<T>): Double;
  end;

{ Statistics<T> }

class function Statistics<T>.Sum(const Values: TList<T>): T;
begin
  Result := Default(T);
  for var Value in Values do
    Result := Result + Value;
end;

class function Statistics<T>.Average(const Values: TList<T>): Double;
begin
  if Values.Count = 0 then
    Result := 0
  else
    Result := Double(Statistics<T>.Sum(Values)) / Values.Count;
end;

var
  Numbers: TList<Double>;
begin
  Numbers := TList<Double>.Create;
  try
    Numbers.Add(10.5);
    Numbers.Add(20.3);
    Numbers.Add(30.1);
    Numbers.Add(40.7);
    Numbers.Add(50.2);

    Writeln('Sum: ', Statistics<Double>.Sum(Numbers):0:2);
    Writeln('Average: ', Statistics<Double>.Average(Numbers):0:2);
  finally
    Numbers.Free;
  end;
end.
