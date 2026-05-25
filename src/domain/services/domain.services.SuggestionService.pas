unit domain.services.SuggestionService;

interface

uses
  domain.interfaces.ICashInventory,
  domain.interfaces.IWithdrawalStrategy,
  domain.interfaces.ISuggestionService,
  domain.exceptions.ImpossibleCompositionException;

type
  TSuggestionService = class(TInterfacedObject, ISuggestionService)
  private
    FInventory: ICashInventory;
    FStrategy: IWithdrawalStrategy;
  public
    constructor Create(AInventory: ICashInventory; AStrategy: IWithdrawalStrategy);
    function SuggestClosestAmounts(ARequested: Currency; AMaxSuggestions: Integer = 5): TArray<Currency>;
  end;

implementation

uses
  System.SysUtils;

constructor TSuggestionService.Create(AInventory: ICashInventory; AStrategy: IWithdrawalStrategy);
begin
  FInventory := AInventory;
  FStrategy := AStrategy;
end;

function TSuggestionService.SuggestClosestAmounts(ARequested: Currency; AMaxSuggestions: Integer): TArray<Currency>;
var
  LList: TArray<Currency>;
  LCurrent: Currency;
  LFound: Integer;
begin
  SetLength(LList, 0);

  LFound := 0;
  LCurrent := ARequested - 1;

  while (LFound < AMaxSuggestions) and (LCurrent > 0) do
  begin
    try
      FStrategy.Compose(FInventory, LCurrent);

      SetLength(LList, Length(LList) + 1);

      LList[High(LList)] := LCurrent;

      Inc(LFound);
    except
      on E: EImpossibleCompositionException do
      begin
      end;
    end;

    LCurrent := LCurrent - 1;
  end;

  Result := LList;
end;

end.
