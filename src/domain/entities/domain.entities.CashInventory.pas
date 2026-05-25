unit domain.entities.CashInventory;

interface
uses
  System.Generics.Collections,
  domain.interfaces.ICashInventory;

type
  TCashInventory = class(TInterfacedObject, ICashInventory)
  private
    FInventory: TDictionary<Currency, Integer>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Add(ADenomination: Currency; AQuantity: Integer);
    procedure Remove(ADenomination: Currency; AQuantity: Integer);
    function GetQuantity(ADenomination: Currency): Integer;
    function GetTotal: Currency;
    function GetDenominations: TArray<Currency>;
    function GetSnapshot: TDictionary<Currency, Integer>;
  end;

implementation

uses
  System.SysUtils;

constructor TCashInventory.Create;
begin
  FInventory := TDictionary<Currency, Integer>.Create;
end;

destructor TCashInventory.Destroy;
begin
  FInventory.Free;
  inherited;
end;

procedure TCashInventory.Add(ADenomination: Currency; AQuantity: Integer);
begin
  if FInventory.ContainsKey(ADenomination) then
    FInventory[ADenomination] := FInventory[ADenomination] + AQuantity
  else
    FInventory.Add(ADenomination, AQuantity);
end;

function TCashInventory.GetDenominations: TArray<Currency>;
begin
  Result := FInventory.Keys.ToArray;
end;

function TCashInventory.GetQuantity(ADenomination: Currency): Integer;
begin
  if FInventory.ContainsKey(ADenomination) then
    Exit(FInventory[ADenomination]);

  Result := 0;
end;

function TCashInventory.GetSnapshot: TDictionary<Currency, Integer>;
var
  LPair: TPair<Currency, Integer>;
begin
  Result := TDictionary<Currency, Integer>.Create;

  for LPair in FInventory do
    Result.Add(LPair.Key, LPair.Value);
end;

function TCashInventory.GetTotal: Currency;
var
  LPair: TPair<Currency, Integer>;
begin
  Result := 0;

  for LPair in FInventory do
    Result := Result + (LPair.Key * LPair.Value);
end;

procedure TCashInventory.Remove(ADenomination: Currency; AQuantity: Integer);
begin
  if not FInventory.ContainsKey(ADenomination) then
    Exit;

  FInventory[ADenomination] := FInventory[ADenomination] - AQuantity;
end;

end.
