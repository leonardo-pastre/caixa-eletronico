unit domain.factories.WithdrawalStrategyFactory;

interface

uses
  domain.interfaces.IWithdrawalStrategy,
  domain.strategies.MinimalNotesStrategy,
  domain.strategies.PreserveLargeNotesStrategy;

type
  TStrategyType = (
    stMinimalNotes,
    stPreserveLargeNotes
  );

  TWithdrawalStrategyFactory = class
  public
    class function CreateStrategy(AType: TStrategyType): IWithdrawalStrategy;
  end;

implementation

class function TWithdrawalStrategyFactory.CreateStrategy(AType: TStrategyType): IWithdrawalStrategy;
begin
  case AType of
    stMinimalNotes: Result := TMinimalNotesStrategy.Create;
    stPreserveLargeNotes: Result := TPreserveLargeNotesStrategy.Create;
  else
    Result := TMinimalNotesStrategy.Create;
  end;
end;

end.
