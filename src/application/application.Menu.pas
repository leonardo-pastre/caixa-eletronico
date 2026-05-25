unit application.Menu;

interface

uses
  domain.interfaces.ICashInventory,
  domain.interfaces.IWithdrawalStrategy,
  domain.interfaces.IAccountRepository,
  domain.interfaces.ISuggestionService,
  domain.services.WithdrawalService,
  domain.factories.WithdrawalStrategyFactory;

type
  TMenu = class
  private
    FInventory: ICashInventory;
    FRepository: IAccountRepository;
    FStrategy: IWithdrawalStrategy;
    FStrategyType: TStrategyType;
    FSuggestionService: ISuggestionService;
    FWithdrawalService: TWithdrawalService;
    FCurrentAccountId: string;
    procedure ShowMenu;
    procedure HandleWithdraw;
    procedure ShowBalance;
    procedure ShowInventory;
    procedure ChangeStrategy;
    procedure ShowCurrentStrategy;
    procedure ConfigureServices;
  public
    constructor Create;
    procedure Run;
  end;

implementation

uses
  System.SysUtils,
  System.Generics.Collections,
  domain.entities.Account,
  domain.entities.CashInventory,
  infrastructure.repositories.MemoryAccountRepository,
  domain.services.SuggestionService,
  infrastructure.notifications.FileNotifier,
  domain.entities.WithdrawalResult,
  shared.Types;

constructor TMenu.Create;
var
  LAccount: TAccount;
begin
  FInventory := TCashInventory.Create;

  FInventory.Add(200, 10);
  FInventory.Add(100, 10);
  FInventory.Add(50, 10);
  FInventory.Add(20, 10);
  FInventory.Add(10, 10);

  FRepository := TMemoryAccountRepository.Create;

  LAccount := TAccount.Create('123', 1000);

  FRepository.Save(LAccount);

  FCurrentAccountId := '123';

  FStrategyType := stMinimalNotes;

  ConfigureServices;
end;

procedure TMenu.ConfigureServices;
begin
  FStrategy := TWithdrawalStrategyFactory.CreateStrategy(FStrategyType);
  FSuggestionService := TSuggestionService.Create(FInventory, FStrategy);
  FWithdrawalService := TWithdrawalService.Create(FInventory, FStrategy, FRepository, FSuggestionService);

  FWithdrawalService.RegisterNotifier(TFileNotifier.Create);
end;

procedure TMenu.ShowMenu;
var
  LAccount: TAccount;
begin
  LAccount := FRepository.GetById(FCurrentAccountId);

  Writeln;
  Writeln('==============================');
  Writeln('      CAIXA ELETRÔNICO');
  Writeln('==============================');
  Writeln;

  Writeln(Format('Conta atual: %s', [LAccount.Id]));
  Writeln(Format('Saldo: R$%.2f', [LAccount.Balance]));

  Writeln;
  Writeln('1 - Realizar saque');
  Writeln('2 - Consultar saldo');
  Writeln('3 - Visualizar inventário');
  Writeln('4 - Alterar estratégia');
  Writeln('5 - Exibir estratégia atual');
  Writeln('0 - Sair');
  Writeln;
end;

procedure TMenu.ShowBalance;
var
  LAccount: TAccount;
begin
  LAccount := FRepository.GetById(FCurrentAccountId);

  Writeln;
  Writeln('==============================');
  Writeln('            SALDO');
  Writeln('==============================');
  Writeln;

  Writeln(Format('Saldo atual: R$%.2f', [LAccount.Balance]));
end;

procedure TMenu.ShowInventory;
var
  LValue: Currency;
begin
  Writeln;
  Writeln('==============================');
  Writeln('         INVENTÁRIO');
  Writeln('==============================');
  Writeln;

  for LValue in FInventory.GetDenominations do
  begin
    Writeln(
      Format(
        'R$%.2f -> %d',
        [
          LValue,
          FInventory.GetQuantity(LValue)
        ]
      )
    );
  end;

  Writeln;

  Writeln(Format('Total disponível: R$%.2f', [FInventory.GetTotal]));
end;

procedure TMenu.ChangeStrategy;
var
  LOption: Integer;
begin
  Writeln;
  Writeln('1 - Menor quantidade de notas');
  Writeln('2 - Preservar notas grandes');
  Writeln;

  Write('Escolha: ');
  Readln(LOption);

  case LOption of
    1: FStrategyType := stMinimalNotes;
    2: FStrategyType := stPreserveLargeNotes;
  else
    Writeln('Estratégia inválida.');
    Exit;
  end;

  ConfigureServices;

  Writeln;
  Writeln('Estratégia alterada com sucesso.');
end;

procedure TMenu.ShowCurrentStrategy;
begin
  Writeln;
  Writeln('==============================');
  Writeln('      ESTRATÉGIA ATUAL');
  Writeln('==============================');
  Writeln;

  case FStrategyType of
    stMinimalNotes: Writeln('Menor quantidade de cédulas');
    stPreserveLargeNotes: Writeln('Preservar cédulas grandes');
  end;
end;

procedure TMenu.HandleWithdraw;
var
  LAmount: Currency;
  LResult: TWithdrawalResult;
  LPair: TPair<Currency, Integer>;
begin
  Writeln;
  Write('Informe o valor do saque: ');
  Readln(LAmount);

  LResult := FWithdrawalService.Withdraw(FCurrentAccountId, LAmount);

  Writeln;
  Writeln(LResult.Message);

  if LResult.Success then
  begin
    Writeln;
    Writeln('Composição entregue:');
    Writeln;

    for LPair in LResult.Composition do
    begin
      Writeln(
        Format(
          '%dx R$%.2f',
          [LPair.Value, LPair.Key]
        )
      );
    end;

    Writeln;

    Writeln(
      Format(
        'Saldo restante: R$%.2f',
        [LResult.RemainingBalance]
      )
    );
  end
  else
  begin
    if Length(LResult.Suggestions) > 0 then
    begin
      Writeln;
      Writeln('Valores sugeridos:');
      Writeln;

      for LAmount in LResult.Suggestions do
      begin
        Writeln(Format('R$%.2f', [LAmount]));
      end;
    end;
  end;
end;

procedure TMenu.Run;
var
  LOption: Integer;
begin
  repeat
    ShowMenu;

    Write('Escolha: ');
    Readln(LOption);

    case LOption of
      1: HandleWithdraw;
      2: ShowBalance;
      3: ShowInventory;
      4: ChangeStrategy;
      5: ShowCurrentStrategy;
    end;
  until LOption = 0;
end;

end.
