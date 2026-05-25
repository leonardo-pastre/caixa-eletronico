unit domain.entities.Account;

interface

type
  TAccount = class
  private
    FId: string;
    FBalance: Currency;
  public
    constructor Create(const AId: string; ABalance: Currency);
    procedure Deposit(AValue: Currency);
    procedure Withdraw(AValue: Currency);
    function HasBalance(AValue: Currency): Boolean;
    property Id: string read FId;
    property Balance: Currency read FBalance;
  end;

implementation

uses
  System.SysUtils;

constructor TAccount.Create(const AId: string; ABalance: Currency);
begin
  FId := AId;
  FBalance := ABalance;
end;

procedure TAccount.Deposit(AValue: Currency);
begin
  FBalance := FBalance + AValue;
end;

function TAccount.HasBalance(AValue: Currency): Boolean;
begin
  Result := FBalance >= AValue;
end;

procedure TAccount.Withdraw(AValue: Currency);
begin
  if not HasBalance(AValue) then
    raise Exception.Create('Saldo insuficiente');

  FBalance := FBalance - AValue;
end;

end.
