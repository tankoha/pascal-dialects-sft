unit BoxTest;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  TBox<T> = record
    Value: T;
    procedure Swap(var Other: TBox<T>);
  end;

implementation

procedure TBox<T>.Swap(var Other: TBox<T>);
begin
  var Temp: T := Value;
  Value := Other.Value;
  Other.Value := Temp;
end;

end.
