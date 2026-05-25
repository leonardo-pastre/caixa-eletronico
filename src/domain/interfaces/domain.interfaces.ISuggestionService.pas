unit domain.interfaces.ISuggestionService;

interface

type
  ISuggestionService = interface
    ['{4A9B4722-913D-4F47-B5C2-1D9A5B7B7C10}']
    function SuggestClosestAmounts(ARequested: Currency; AMaxSuggestions: Integer = 5): TArray<Currency>;
  end;

implementation

end.
