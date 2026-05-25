program CaixaEletronico;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils,
  System.Generics.Collections,
  domain.services.WithdrawalService in 'src\domain\services\domain.services.WithdrawalService.pas',
  infrastructure.repositories.MemoryAccountRepository in 'src\infrastructure\repositories\infrastructure.repositories.MemoryAccountRepository.pas',
  infrastructure.notifications.FileNotifier in 'src\infrastructure\notifications\infrastructure.notifications.FileNotifier.pas',
  domain.strategies.PreserveLargeNotesStrategy in 'src\domain\strategies\domain.strategies.PreserveLargeNotesStrategy.pas',
  domain.strategies.MinimalNotesStrategy in 'src\domain\strategies\domain.strategies.MinimalNotesStrategy.pas',
  domain.entities.CashInventory in 'src\domain\entities\domain.entities.CashInventory.pas',
  domain.entities.Account in 'src\domain\entities\domain.entities.Account.pas',
  domain.interfaces.IAccountRepository in 'src\domain\interfaces\domain.interfaces.IAccountRepository.pas',
  domain.interfaces.INotifier in 'src\domain\interfaces\domain.interfaces.INotifier.pas',
  domain.interfaces.IWithdrawalStrategy in 'src\domain\interfaces\domain.interfaces.IWithdrawalStrategy.pas',
  domain.interfaces.ICashInventory in 'src\domain\interfaces\domain.interfaces.ICashInventory.pas',
  shared.Types in 'src\shared\shared.Types.pas',
  domain.exceptions.AccountNotFoundException in 'src\domain\exceptions\domain.exceptions.AccountNotFoundException.pas',
  domain.exceptions.InsufficientFundsException in 'src\domain\exceptions\domain.exceptions.InsufficientFundsException.pas',
  domain.exceptions.ImpossibleCompositionException in 'src\domain\exceptions\domain.exceptions.ImpossibleCompositionException.pas',
  domain.interfaces.ISuggestionService in 'src\domain\interfaces\domain.interfaces.ISuggestionService.pas',
  domain.services.SuggestionService in 'src\domain\services\domain.services.SuggestionService.pas',
  domain.entities.WithdrawalResult in 'src\domain\entities\domain.entities.WithdrawalResult.pas',
  domain.factories.WithdrawalStrategyFactory in 'src\domain\factories\domain.factories.WithdrawalStrategyFactory.pas',
  application.Menu in 'src\application\application.Menu.pas';

var
  LMenu: TMenu;
begin
  LMenu := TMenu.Create;
  try
    LMenu.Run;
  finally
    FreeAndNil(LMenu);
  end;
end.
