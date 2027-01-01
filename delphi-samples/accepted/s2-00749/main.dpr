program GenericExceptionDemo;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Generics.Collections, System.Classes;

type
  EmptyListException = class(Exception);

  GenericProcessor<T> = class
  public
    procedure Process(List: TList<T>);
  end;

{ GenericProcessor<T> }

procedure GenericProcessor<T>.Process(List: TList<T>);
begin
  if List.Count = 0 then
    raise EmptyListException.Create('The list is empty.');
  for var Item in List do
    Writeln(Item);
end;

var
  Processor: GenericProcessor<String>;
  Items: TList<String>;
begin
  Processor := GenericProcessor<String>.Create;
  try
    Items := TList<String>.Create;
    try
      Items.Add('First');
      Items.Add('Second');
      Processor.Process(Items);
    finally
      Items.Free;
    end;

    Items := TList<String>.Create;
    try
      try
        Processor.Process(Items);
      except
        on E: EmptyListException do
          Writeln('Caught exception: ', E.Message);
      end;
    finally
      Items.Free;
    end;
  finally
    Processor.Free;
  end;
end.
