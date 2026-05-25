unit domain.entities.WithdrawalResult;

interface

uses
  shared.Types;

type
  TWithdrawalResult = class
  private
    FSuccess: Boolean;
    FMessage: string;
    FComposition: TNoteComposition;
    FSuggestions: TArray<Currency>;
    FRequestedAmount: Currency;
    FRemainingBalance: Currency;
  public
    constructor Create;
    destructor Destroy; override;
    property Success: Boolean read FSuccess write FSuccess;
    property Message: string read FMessage write FMessage;
    property Composition: TNoteComposition read FComposition write FComposition;
    property Suggestions: TArray<Currency> read FSuggestions write FSuggestions;
    property RequestedAmount: Currency read FRequestedAmount write FRequestedAmount;
    property RemainingBalance: Currency read FRemainingBalance write FRemainingBalance;
  end;

implementation

constructor TWithdrawalResult.Create;
begin
  FComposition := TNoteComposition.Create;
end;

destructor TWithdrawalResult.Destroy;
begin
  FComposition.Free;
  inherited;
end;

end.
