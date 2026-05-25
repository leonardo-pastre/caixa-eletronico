unit domain.interfaces.ICashInventory;

interface
uses
  System.Generics.Collections;
type
  ICashInventory = interface
    ['{8A58C1A4-AC89-4A73-B4B0-2D0A5D2C9210}']
    procedure Add(ADenomination: Currency; AQuantity: Integer);
    procedure Remove(ADenomination: Currency; AQuantity: Integer);
    function GetQuantity(ADenomination: Currency): Integer;
    function GetTotal: Currency;
    function GetDenominations: TArray<Currency>;
    function GetSnapshot: TDictionary<Currency, Integer>;
  end;
implementation
end.
