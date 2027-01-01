program TestContainer;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, Container;

var
  Container: TContainer<Integer>;
  Found: Integer;
begin
  Container := TContainer<Integer>.Create;
  try
    Container.Add(1);
    Container.Add(2);
    Container.Add(3);
    Container.Add(4);

    Found := Container.Find(
      function(const X: Integer): Boolean
      begin
        Result := (X mod 2 = 0);
      end
    );

    if Found <> 0 then
      Writeln('Found: ', Found)
    else
      Writeln('Not found');
  finally
    Container.Free;
  end;
end.
