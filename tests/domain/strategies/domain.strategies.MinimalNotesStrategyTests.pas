unit domain.strategies.MinimalNotesStrategyTests;

interface

uses
  DUnitX.TestFramework;

type
  [TestFixture]
  TMinimalNotesStrategyTests = class
  public
    [Test]
    procedure DeveComporComMenorQuantidade;
  end;

implementation

uses
  domain.entities.CashInventory,
  domain.strategies.MinimalNotesStrategy,
  shared.Types;

{ TMinimalNotesStrategyTests }

procedure TMinimalNotesStrategyTests.DeveComporComMenorQuantidade;
var
  LInventory: TCashInventory;
  LStrategy: TMinimalNotesStrategy;
  LComposition: TNoteComposition;
begin
  LInventory := TCashInventory.Create;

  LInventory.Add(100, 10);
  LInventory.Add(50, 10);

  LStrategy := TMinimalNotesStrategy.Create;

  LComposition := LStrategy.Compose(
    LInventory,
    150
  );

  Assert.AreEqual(1, LComposition[100]);
  Assert.AreEqual(1, LComposition[50]);
end;

initialization
  TDUnitX.RegisterTestFixture(TMinimalNotesStrategyTests);

end.
