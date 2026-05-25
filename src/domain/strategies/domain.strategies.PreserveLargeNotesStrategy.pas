unit domain.strategies.PreserveLargeNotesStrategy;

interface

uses
  shared.Types,
  System.Generics.Collections,
  domain.interfaces.IWithdrawalStrategy,
  domain.interfaces.ICashInventory,
  domain.exceptions.ImpossibleCompositionException;

type
  TPreserveLargeNotesStrategy = class(TInterfacedObject, IWithdrawalStrategy)
  public
    function Compose(const AInventory: ICashInventory; AAmount: Currency): TNoteComposition;
  end;

implementation

uses
  System.Generics.Defaults;

function SortAsc(const Left, Right: Currency): Integer;
begin
  if Left > Right then Exit(1);
  if Left < Right then Exit(-1);
  Result := 0;
end;

function TPreserveLargeNotesStrategy.Compose(const AInventory: ICashInventory; AAmount: Currency): TNoteComposition;
var
  LDenominations: TArray<Currency>;
  LValue: Currency;
  LRemaining: Currency;
  LQuantity: Integer;
begin
  Result := TNoteComposition.Create;
  LRemaining := AAmount;
  LDenominations := AInventory.GetDenominations;
  TArray.Sort<Currency>(LDenominations, TComparer<Currency>.Construct(SortAsc));

  for LValue in LDenominations do
  begin
    while (LRemaining >= LValue) and (AInventory.GetQuantity(LValue) > 0) do
    begin
      LQuantity := 0;

      if Result.ContainsKey(LValue) then
        LQuantity := Result[LValue];

      Result.AddOrSetValue(LValue, LQuantity + 1);
      AInventory.Remove(LValue, 1);
      LRemaining := LRemaining - LValue;
    end;
  end;

  if LRemaining > 0 then
    raise EImpossibleCompositionException.Create('Não foi possível compor o valor solicitado');
end;

end.
