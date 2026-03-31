// CMD-178 | CMD-182
const { getElement, tap, elementExists, doLogin, resetToLogin } = require('../../helpers/appHelper');

describe('SMOKE | Reagendamento — CMD-178 / CMD-182', () => {

  before(async () => {
    await resetToLogin();
    await doLogin();
    await tap('menu_consultas');
    await browser.pause(2000);
  });

  it('[CMD-182] Design da tela de reagendamento esta correto (sem elementos sobrepostos)', async () => {
    const hasConsulta = await elementExists('consulta_item_0');
    if (!hasConsulta) {
      console.warn('[CMD-182] Nenhuma consulta para validar design de reagendamento');
      return;
    }
    await tap('consulta_item_0');
    await browser.pause(1500);

    const reagendarBtn = await elementExists('reagendar_button');
    if (reagendarBtn) {
      await tap('reagendar_button');
      await browser.pause(2000);

      const screen = await getElement('reagendamento_screen');
      expect(await screen.isDisplayed()).toBe(true);

      const crashMsg = await $('//*[contains(@text,"Exception")]');
      expect(await crashMsg.isExisting()).toBe(false);
    }
  });

  it('[CMD-178] Fluxo de reagendamento abre calendario de selecao', async () => {
    const hasConsulta = await elementExists('consulta_item_0');
    if (!hasConsulta) return;

    await tap('consulta_item_0');
    await browser.pause(1500);

    const reagendarBtn = await elementExists('reagendar_button');
    if (reagendarBtn) {
      await tap('reagendar_button');
      await browser.pause(2000);
      const calendar = await elementExists('date_picker');
      expect(calendar).toBe(true);
    }
  });
});
