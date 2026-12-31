unit AccountTypes;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  TAccount = record
  private
    FBalance: Integer;
  public
    function Deposit(Amount: Integer): Boolean;
    function Withdraw(Amount: Integer): Boolean;
    property Balance: Integer read FBalance;
  end;

  TLog<T> = class
  private
    FItems: TList<T>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(const Item: T);
    function Count: Integer;
    function GetItem(Index: Integer): T;
  end;

implementation

{ TAccount }

function TAccount.Deposit(Amount: Integer): Boolean;
begin
  if Amount > 0 then
  begin
    FBalance := FBalance + Amount;
    Result := True;
  end
  else
    Result := False;
end;

function TAccount.Withdraw(Amount: Integer): Boolean;
begin
  if (Amount < 0) and ((FBalance + Amount) >= 0) then
  begin
    FBalance := FBalance + Amount;
    Result := True;
  end
  else
    Result := False;
end;

{ TLog<T> }

constructor TLog<T>.Create;
begin
  FItems := TList<T>.Create;
end;

destructor TLog<T>.Destroy;
begin
  FItems.Free;
  inherited;
end;

procedure TLog<T>.Add(const Item: T);
begin
  FItems.Add(Item);
end;

function TLog<T>.Count: Integer;
begin
  Result := FItems.Count;
end;

function TLog<T>.GetItem(Index: Integer): T;
begin
  Result := FItems[Index];
end;

end.
