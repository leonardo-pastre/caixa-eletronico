unit domain.strategies.TPreserveLargeNotesStrategyTests;

interface

uses
  DUnitX.TestFramework;

type
  [TestFixture]
  TPreserveLargeNotesStrategyTests = class
  public
    [Test]
    procedure DevePreservarCedulasGrandes;
  end;

implementation

uses
  domain.entities.CashInventory,
  domain.interfaces.ICashInventory,
  domain.interfaces.IWithdrawalStrategy,
  domain.strategies.PreserveLargeNotesStrategy,
  shared.Types;

{ TPreserveLargeNotesStrategyTests }

procedure TPreserveLargeNotesStrategyTests.DevePreservarCedulasGrandes;
var
  LInventory: ICashInventory;
  LStrategy: IWithdrawalStrategy;
  LComposition: TNoteComposition;
begin
  LInventory := TCashInventory.Create;

  // Cenário:
  // Estratégia deve tentar usar notas menores primeiro

  LInventory.Add(100, 10);
  LInventory.Add(50, 10);
  LInventory.Add(20, 10);
  LInventory.Add(10, 10);

  LStrategy := TPreserveLargeNotesStrategy.Create;

  LComposition := LStrategy.Compose(LInventory, 80);

  // Esperado: 4x20
  // e não: 50 + 20 + 10

  Assert.IsTrue(LComposition.ContainsKey(10));
  Assert.AreEqual(8, LComposition[10]);
  Assert.IsFalse(LComposition.ContainsKey(100));
  Assert.IsFalse(LComposition.ContainsKey(50));
  Assert.IsFalse(LComposition.ContainsKey(20));
end;

initialization
  TDUnitX.RegisterTestFixture(TPreserveLargeNotesStrategyTests);

end.
