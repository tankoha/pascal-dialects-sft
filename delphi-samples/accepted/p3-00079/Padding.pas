unit Padding;

interface

uses
  System.SysUtils;

type
  TPaddingOption = (poLeft, poRight);

function PadName(const Name: string; Option: TPaddingOption): string;

implementation

function PadName(const Name: string; Option: TPaddingOption): string;
begin
  case Option of
    poLeft: Result := Name.PadLeft(10);
    poRight: Result := Name.PadRight(10);
  end;
end;

end.
