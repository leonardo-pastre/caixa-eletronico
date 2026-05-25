unit domain.interfaces.IWithdrawalStrategy;

interface

uses
  System.Generics.Collections,
  shared.Types,
  domain.interfaces.ICashInventory;

type
  IWithdrawalStrategy = interface
    ['{E7B06D40-91B6-4F2E-BAB0-C9D4D17B5B01}']
    function Compose(const AInventory: ICashInventory; AAmount: Currency): TNoteComposition;
  end;

implementation

end.
