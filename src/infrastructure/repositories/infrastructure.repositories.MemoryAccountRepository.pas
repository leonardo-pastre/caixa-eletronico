unit infrastructure.repositories.MemoryAccountRepository;

interface

uses
  System.Generics.Collections,
  domain.entities.Account,
  domain.interfaces.IAccountRepository;

type
  TMemoryAccountRepository = class(TInterfacedObject, IAccountRepository)
  private
    FAccounts: TObjectDictionary<string, TAccount>;
  public
    constructor Create;
    destructor Destroy; override;
    function GetById(const AId: string): TAccount;
    procedure Save(const AAccount: TAccount);
  end;

implementation

constructor TMemoryAccountRepository.Create;
begin
  FAccounts := TObjectDictionary<string, TAccount>.Create([
    doOwnsValues
  ]);
end;

destructor TMemoryAccountRepository.Destroy;
begin
  FAccounts.Free;
  inherited;
end;

function TMemoryAccountRepository.GetById(const AId: string): TAccount;
begin
  if not FAccounts.TryGetValue(AId, Result) then
    Result := nil;
end;

procedure TMemoryAccountRepository.Save(const AAccount: TAccount);
begin
  FAccounts.AddOrSetValue(AAccount.Id, AAccount);
end;

end.
