unit domain.interfaces.IAccountRepository;

interface

uses
  domain.entities.Account;

type
  IAccountRepository = interface
    ['{A404DD8F-7C65-48D5-AC3E-7F5C5AA77D85}']
    function GetById(const AId: string): TAccount;
    procedure Save(const AAccount: TAccount);
  end;

implementation

end.
