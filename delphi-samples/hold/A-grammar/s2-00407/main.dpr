program StringPairs;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TStringPair<T> = record
    Key: T;
    Value: string;
    procedure Print(KeyToStr: TKeyToStr<T>);
  end;

  TKeyToStr<T> = reference to function(K: T): string;

procedure TStringPair<T>.Print(KeyToStr: TKeyToStr<T>);
begin
  WriteLn('Key: ', KeyToStr(Key), ', Value: ', Value);
end;

var
  IntPair: TStringPair<Integer>;
  DoublePair: TStringPair<Double>;
  StrPair: TStringPair<string>;
begin
  IntPair.Key := 42;
  IntPair.Value := 'Answer';
  IntPair.Print(function(K: Integer): string begin Result := K.ToString; end);

  DoublePair.Key := 3.14159;
  DoublePair.Value := 'Pi';
  DoublePair.Print(function(K: Double): string begin Result := FloatToStr(K); end);

  StrPair.Key := 'Name';
  StrPair.Value := 'Alice';
  StrPair.Print(function(K: string): string begin Result := K; end);
end.
