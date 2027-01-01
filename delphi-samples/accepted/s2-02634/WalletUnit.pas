unit WalletUnit;

interface

uses
  System.SysUtils, System.Generics.Collections;

type
  TTransaction = record
    Amount: Double;
    Date: TDate;
    Description: string;
  end;

  EWalletFull = class(Exception);

  TWallet = class
  private
    FTransactions: TList<TTransaction>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure AddTransaction(const Trans: TTransaction);
  end;

implementation

{ TWallet }

constructor TWallet.Create;
begin
  FTransactions := TList<TTransaction>.Create;
end;

destructor TWallet.Destroy;
begin
  FTransactions.Free;
  inherited;
end;

procedure TWallet.AddTransaction(const Trans: TTransaction);
begin
  if FTransactions.Count >= 10 then
    raise EWalletFull.Create('Wallet is full');
  FTransactions.Add(Trans);
end;

end.
