unit TestApply;

interface

uses
  System.SysUtils;

type
  TFunc<Integer> = reference to function: Integer;

function Apply(func: TFunc<Integer>): Integer;

implementation

function Apply(func: TFunc<Integer>): Integer;
begin
  Result := func();
end;

end.
