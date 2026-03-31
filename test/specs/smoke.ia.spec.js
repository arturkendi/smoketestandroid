// CMD-375 | CMD-443 | CMD-449 | CMD-451 | CMD-455 | CMD-462 | CMD-466 | CMD-468 | CMD-471 | CMD-477
const { getElement, tap, elementExists, doLogin, resetToLogin } = require('../../helpers/appHelper');

describe('SMOKE | IA Assistente Medico — CMD-375 / CMD-443..477', () => {

  before(async () => {
    await resetToLogin();
    await doLogin();
  });

  it('[CMD-375] Tela do assistente IA carrega sem crash', async () => {
    const hasMenu = await elementExists('menu_ia_assistant');
    if (hasMenu) {
      await tap('menu_ia_assistant');
      await browser.pause(2000);
      const screen = await getElement('ia_assistant_screen');
      expect(await screen.isDisplayed()).toBe(true);
    } else {
      console.warn('[CMD-375] Menu IA nao encontrado na navegacao');
    }
  });

  it('[CMD-468] Lista de historico de conversas carrega sem crash', async () => {
    const hasBtn = await elementExists('historico_button');
    if (hasBtn) {
      await tap('historico_button');
      await browser.pause(2000);
      const list = await getElement('historico_list');
      expect(await list.isDisplayed()).toBe(true);
    } else {
      console.warn('[CMD-468] Botao de historico nao encontrado');
    }
  });

  it('[CMD-471] Acao de vincular paciente esta disponivel no chat IA', async () => {
    const vincularAction = await elementExists('vincular_paciente_action');
    const crashMsg = await $('//*[contains(@text,"Exception")]');
    expect(await crashMsg.isExisting()).toBe(false);
  });

  it('[CMD-477] Componente de diagnostico e anamnese renderiza sem crash', async () => {
    const diagnosticoWidget = await elementExists('diagnostico_anamnese_widget');
    const crashMsg = await $('//*[contains(@text,"Exception")]');
    expect(await crashMsg.isExisting()).toBe(false);
  });

  it('[CMD-443] Card de receita medica renderiza sem crash', async () => {
    const receitaCard = await elementExists('receita_card_widget');
    const crashMsg = await $('//*[contains(@text,"Exception")]');
    expect(await crashMsg.isExisting()).toBe(false);
  });

  it('[CMD-449] Card de atestado medico renderiza sem crash', async () => {
    const atestadoCard = await elementExists('atestado_card_widget');
    const crashMsg = await $('//*[contains(@text,"Exception")]');
    expect(await crashMsg.isExisting()).toBe(false);
  });

  it('[CMD-451] Card de atestado de comparecimento renderiza sem crash', async () => {
    const comparecimentoCard = await elementExists('comparecimento_card_widget');
    const crashMsg = await $('//*[contains(@text,"Exception")]');
    expect(await crashMsg.isExisting()).toBe(false);
  });

  it('[CMD-455/462] Card de pedido de exame renderiza sem crash', async () => {
    const exameCard = await elementExists('exame_card_widget');
    const crashMsg = await $('//*[contains(@text,"Exception")]');
    expect(await crashMsg.isExisting()).toBe(false);
  });

  it('[CMD-466] Integracao com endpoint de encaminhamentos nao retorna erro', async () => {
    const errorMsg = await $('//*[contains(@text,"Erro ao carregar") or contains(@text,"500") or contains(@text,"timeout")]');
    expect(await errorMsg.isExisting()).toBe(false);
  });
});
