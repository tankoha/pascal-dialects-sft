program TestContainer;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, Containers;

var
  Container: TContainer<Integer>;
  FoundIndex: Integer;
begin
  Container := TContainer<Integer>.Create;
  try
    Container.Add(10);
    Container.Add(20);
    Container.Add(30);

    FoundIndex := Container.Find(20);
    Writeln('Found at index: ', FoundIndex);

    if Container.Remove(10) then
      Writeln('Removed 10')
    else
      Writeln('10 not found');

    Container.Clear;
    Writeln('Container cleared');
  finally
    Container.Free;
  end;
end.
