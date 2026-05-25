unit domain.services.WithdrawalServiceTests;

interface

uses
  DUnitX.TestFramework;

type
  [TestFixture]
  TWithdrawalServiceTests = class
  public
    [Test]
    procedure DeveRealizarSaque;
    [Test]
    procedure DeveFalharSemSaldo;
  end;

implementation

uses
  System.SysUtils,
  domain.entities.Account,
  domain.entities.CashInventory,
  domain.strategies.MinimalNotesStrategy,
  domain.services.WithdrawalService,
  domain.services.SuggestionService,
  domain.interfaces.ISuggestionService,
  domain.exceptions.InsufficientFundsException,
  infrastructure.repositories.MemoryAccountRepository;

procedure TWithdrawalServiceTests.DeveFalharSemSaldo;
var
  LInventory: TCashInventory;
  LRepository: TMemoryAccountRepository;
  LStrategy: TMinimalNotesStrategy;
  LSuggestionService: ISuggestionService;
  LService: TWithdrawalService;
  LAccount: TAccount;
begin
  LInventory := TCashInventory.Create;
  LInventory.Add(100, 10);
  LRepository := TMemoryAccountRepository.Create;
  LAccount := TAccount.Create('1', 50);
  LRepository.Save(LAccount);
  LStrategy := TMinimalNotesStrategy.Create;
  LSuggestionService := TSuggestionService.Create(LInventory, LStrategy);

  LService := TWithdrawalService.Create(
    LInventory,
    LStrategy,
    LRepository,
    LSuggestionService
  );

  Assert.WillRaise(
    procedure
    begin
      LService.Withdraw('1', 100);
    end,
    EInsufficientFundsException
  );
end;

procedure TWithdrawalServiceTests.DeveRealizarSaque;
var
  LInventory: TCashInventory;
  LRepository: TMemoryAccountRepository;
  LStrategy: TMinimalNotesStrategy;
  LService: TWithdrawalService;
  LSuggestionService: ISuggestionService;
  LAccount: TAccount;
begin
  LInventory := TCashInventory.Create;
  LInventory.Add(100, 10);
  LRepository := TMemoryAccountRepository.Create;
  LAccount := TAccount.Create('1', 1000);
  LRepository.Save(LAccount);
  LStrategy := TMinimalNotesStrategy.Create;
  LSuggestionService := TSuggestionService.Create(LInventory, LStrategy);

  LService := TWithdrawalService.Create(
    LInventory,
    LStrategy,
    LRepository,
    LSuggestionService
  );

  LService.Withdraw('1', 100);

  Assert.AreEqual<Currency>(Currency(900), LAccount.Balance);
end;

initialization
  TDUnitX.RegisterTestFixture(TWithdrawalServiceTests);

end.
