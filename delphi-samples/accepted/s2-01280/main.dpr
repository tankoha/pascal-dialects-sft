program TestContainer;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, ContainerUnit;

var
  Container: TContainer<Integer>;
begin
  Container := TContainer<Integer>.Create;
  try
    Container.Add(1);
    Container.Add(2);
    Container.Add(3);

    Container.Process(
      procedure(const Item: Integer)
      begin
        WriteLn(Item);
      end
    );
  finally
    Container.Free;
  end;
end.
