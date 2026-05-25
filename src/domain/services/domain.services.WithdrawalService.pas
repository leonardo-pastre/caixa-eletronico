unit domain.services.WithdrawalService;

interface

uses
  System.Generics.Collections,
  domain.interfaces.ICashInventory,
  domain.interfaces.IWithdrawalStrategy,
  domain.interfaces.INotifier,
  domain.interfaces.IAccountRepository,
  domain.entities.WithdrawalResult,
  domain.interfaces.ISuggestionService,
  domain.entities.Account,
  domain.exceptions.AccountNotFoundException,
  domain.exceptions.InsufficientFundsException,
  domain.exceptions.ImpossibleCompositionException,
  shared.Types;

type
  TWithdrawalService = class
  private
    FInventory: ICashInventory;
    FStrategy: IWithdrawalStrategy;
    FRepository: IAccountRepository;
    FSuggestionService: ISuggestionService;
    FNotifiers: TList<INotifier>;
  public
    constructor Create(AInventory: ICashInventory; AStrategy: IWithdrawalStrategy; ARepository: IAccountRepository;
      ASuggestionService: ISuggestionService
    );
    destructor Destroy; override;
    procedure RegisterNotifier(ANotifier: INotifier);
    function Withdraw(const AAccountId: string; AAmount: Currency): TWithdrawalResult;
  end;

implementation

uses
  System.SysUtils;

constructor TWithdrawalService.Create(AInventory: ICashInventory; AStrategy: IWithdrawalStrategy;
  ARepository: IAccountRepository; ASuggestionService: ISuggestionService);
begin
  FInventory := AInventory;
  FStrategy := AStrategy;
  FRepository := ARepository;
  FSuggestionService := ASuggestionService;

  FNotifiers := TList<INotifier>.Create;
end;

destructor TWithdrawalService.Destroy;
begin
  FNotifiers.Free;
  inherited;
end;

procedure TWithdrawalService.RegisterNotifier(ANotifier: INotifier);
begin
  FNotifiers.Add(ANotifier);
end;

function TWithdrawalService.Withdraw(const AAccountId: string; AAmount: Currency): TWithdrawalResult;
var
  LAccount: TAccount;
  LComposition: TNoteComposition;
  LPair: TPair<Currency, Integer>;
  LNotifier: INotifier;
begin
  Result := TWithdrawalResult.Create;

  try
    LAccount := FRepository.GetById(AAccountId);

    if not Assigned(LAccount) then
      raise EAccountNotFoundException.Create('Conta não encontrada.');

    if not LAccount.HasBalance(AAmount) then
      raise EInsufficientFundsException.Create('Saldo insuficiente.');

    LComposition := FStrategy.Compose(
      FInventory,
      AAmount
    );

    for LPair in LComposition do
      FInventory.Remove(
        LPair.Key,
        LPair.Value
      );

    LAccount.Withdraw(AAmount);

    Result.Success := True;
    Result.Message := 'Saque realizado com sucesso.';
    Result.RequestedAmount := AAmount;
    Result.RemainingBalance := LAccount.Balance;
    Result.Composition := LComposition;

    for LNotifier in FNotifiers do
      LNotifier.Notify(
        Format(
          'Saque realizado. Conta=%s Valor=%.2f',
          [AAccountId, AAmount]
        )
      );
  except
    on E: EImpossibleCompositionException do
    begin
      Result.Success := False;
      Result.Message := E.Message;
      Result.Suggestions := FSuggestionService.SuggestClosestAmounts(AAmount);
    end;

    on E: EAccountNotFoundException do
      raise;

    on E: EInsufficientFundsException do
      raise;

    on E: Exception do
    begin
      Result.Success := False;
      Result.Message := E.Message;
    end;
  end;
end;

end.
