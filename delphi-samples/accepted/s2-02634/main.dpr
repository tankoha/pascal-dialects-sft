program TestWallet;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, WalletUnit;

var
  Wallet: TWallet;
  Trans: TTransaction;
  i: Integer;
begin
  Wallet := TWallet.Create;
  try
    for i := 1 to 12 do
    begin
      Trans.Amount := i * 10.5;
      Trans.Date := EncodeDate(2024, 1, i);
      Trans.Description := 'Transaction ' + IntToStr(i);
      try
        Wallet.AddTransaction(Trans);
      except
        on E: EWalletFull do
          Writeln('Wallet full');
      end;
    end;
  finally
    Wallet.Free;
  end;
end.
