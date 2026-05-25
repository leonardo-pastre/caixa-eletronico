unit domain.strategies.MinimalNotesStrategy;

interface

uses
  shared.Types,
  domain.interfaces.ICashInventory,
  domain.interfaces.IWithdrawalStrategy,
  domain.exceptions.ImpossibleCompositionException;

type
  TMinimalNotesStrategy = class(TInterfacedObject, IWithdrawalStrategy)
  public
    function Compose(const AInventory: ICashInventory; AAmount: Currency): TNoteComposition;
  end;

implementation

uses
  System.SysUtils,
  System.Generics.Collections,
  System.Generics.Defaults;

function DescSort(const Left, Right: Currency): Integer;
begin
  if Left > Right then Exit(-1);
  if Left < Right then Exit(1);

  Result := 0;
end;

function TMinimalNotesStrategy.Compose(const AInventory: ICashInventory; AAmount: Currency): TNoteComposition;
var
  LRemaining: Currency;
  LValue: Currency;
  LCount: Integer;
  LAvailable: Integer;
  LDenominations: TArray<Currency>;
begin
  Result := TNoteComposition.Create;

  LRemaining := AAmount;

  LDenominations := AInventory.GetDenominations;

  TArray.Sort<Currency>(
    LDenominations,
    TComparer<Currency>.Construct(DescSort)
  );

  for LValue in LDenominations do
  begin
    LAvailable := AInventory.GetQuantity(LValue);

    while (LRemaining >= LValue) and (LAvailable > 0) do
    begin
      if Result.ContainsKey(LValue) then
        LCount := Result[LValue]
      else
        LCount := 0;

      Result.AddOrSetValue(LValue, LCount + 1);

      LRemaining := LRemaining - LValue;

      Dec(LAvailable);
    end;
  end;

  if LRemaining > 0 then
    raise EImpossibleCompositionException.Create('Não foi possível compor o valor solicitado.');
end;

end.
