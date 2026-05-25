unit domain.services.SuggestionServiceTests;

interface

uses
  DUnitX.TestFramework;

type
  [TestFixture]
  TSuggestionServiceTests = class
  public
    [Test]
    procedure DeveSugerirValoresAlternativos;

    [Test]
    procedure DeveRetornarListaVaziaQuandoNaoExistirSugestao;
  end;

implementation

uses
  System.SysUtils,
  domain.entities.CashInventory,
  domain.services.SuggestionService,
  domain.strategies.MinimalNotesStrategy,
  domain.interfaces.ICashInventory,
  domain.interfaces.IWithdrawalStrategy,
  domain.interfaces.ISuggestionService;

procedure TSuggestionServiceTests.DeveRetornarListaVaziaQuandoNaoExistirSugestao;
var
  LInventory: ICashInventory;
  LStrategy: IWithdrawalStrategy;
  LService: ISuggestionService;
  LSuggestions: TArray<Currency>;
begin
  LInventory := TCashInventory.Create;

  // Caixa vazio

  LStrategy := TMinimalNotesStrategy.Create;

  LService := TSuggestionService.Create(
    LInventory,
    LStrategy
  );

  LSuggestions := LService.SuggestClosestAmounts(100, 5);

  Assert.AreEqual(0, Length(LSuggestions));
end;

procedure TSuggestionServiceTests.DeveSugerirValoresAlternativos;
var
  LInventory: ICashInventory;
  LStrategy: IWithdrawalStrategy;
  LService: ISuggestionService;
  LSuggestions: TArray<Currency>;
begin
  LInventory := TCashInventory.Create;

  // Caixa possui apenas notas de 100

  LInventory.Add(100, 2);

  LStrategy := TMinimalNotesStrategy.Create;

  LService := TSuggestionService.Create(
    LInventory,
    LStrategy
  );

  // Solicitação impossível:
  // 150 não pode ser composto

  LSuggestions := LService.SuggestClosestAmounts(150, 5);

  Assert.IsTrue(Length(LSuggestions) > 0);
  Assert.AreEqual<Currency>(Currency(100), LSuggestions[0]);
end;

initialization
  TDUnitX.RegisterTestFixture(TSuggestionServiceTests);

end.
