unit domain.strategies.StrategyTests;

interface

uses
  DUnitX.TestFramework;

type
  [TestFixture]
  TStrategyTests = class
  public
    [Test]
    procedure StrategyNaoDeveAlterarInventario;
    [Test]
    procedure DeveFalharQuandoNaoExistirComposicao;
  end;

implementation

uses
  domain.entities.CashInventory,
  domain.interfaces.ICashInventory,
  domain.interfaces.IWithdrawalStrategy,
  domain.strategies.MinimalNotesStrategy,
  domain.strategies.PreserveLargeNotesStrategy,
  domain.exceptions.ImpossibleCompositionException,
  shared.Types;

procedure TStrategyTests.DeveFalharQuandoNaoExistirComposicao;
var
  LInventory: ICashInventory;
  LStrategy: IWithdrawalStrategy;
begin
  LInventory := TCashInventory.Create;

  // Apenas notas de 100

  LInventory.Add(100, 2);

  LStrategy := TPreserveLargeNotesStrategy.Create;

  Assert.WillRaise(
    procedure
    begin
      LStrategy.Compose(
        LInventory,
        150
      );
    end,
    EImpossibleCompositionException
  );
end;

procedure TStrategyTests.StrategyNaoDeveAlterarInventario;
var
  LInventory: TCashInventory;
  LStrategy: TMinimalNotesStrategy;
begin
  LInventory := TCashInventory.Create;

  LInventory.Add(100, 10);

  LStrategy := TMinimalNotesStrategy.Create;

  LStrategy.Compose(LInventory, 100);

  Assert.AreEqual(10, LInventory.GetQuantity(100));
end;

initialization
  TDUnitX.RegisterTestFixture(TStrategyTests);

end.
