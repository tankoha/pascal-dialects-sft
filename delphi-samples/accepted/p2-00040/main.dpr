program TestStringTransform;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, StringTransform;

var
  InputStrings: TList<string>;
  ResultList: TList<Integer>;
  i: Integer;
begin
  InputStrings := TList<string>.Create;
  try
    InputStrings.Add('10');
    InputStrings.Add('20');
    InputStrings.Add('30');

    ResultList := TUtils.TransformStrings<Integer>(InputStrings,
      function(const S: string): Integer
      begin
        Result := StrToInt(S);
      end);

    for i := 0 to ResultList.Count - 1 do
      Writeln(ResultList[i]);
  finally
    InputStrings.Free;
    ResultList.Free;
  end;
end.
