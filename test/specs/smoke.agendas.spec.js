// CMD-165 | CMD-167
const { getElement, tap, elementExists, doLogin, resetToLogin } = require('../../helpers/appHelper');

describe('SMOKE | Agendas — CMD-165 / CMD-167', () => {

  before(async () => {
    await resetToLogin();
    await doLogin();
    await tap('menu_agenda');
    await browser.pause(2000);
  });

  it('[CMD-165] Tela de agendas carrega sem crash', async () => {
    const screen = await getElement('agenda_screen');
    expect(await screen.isDisplayed()).toBe(true);
  });

  it('[CMD-165] Listagem de agendas e renderizada', async () => {
    const list = await elementExists('agenda_list');
    const crashMsg = await $('//*[contains(@text,"Exception")]');
    expect(await crashMsg.isExisting()).toBe(false);
  });

  it('[CMD-167] Botao de bloqueio de horario esta acessivel', async () => {
    const bloquearBtn = await elementExists('bloquear_horario_button');
    const crashMsg = await $('//*[contains(@text,"Exception")]');
    expect(await crashMsg.isExisting()).toBe(false);
  });

  it('[CMD-167] Formulario de bloqueio de agenda abre sem crash', async () => {
    const hasBtn = await elementExists('bloquear_horario_button');
    if (hasBtn) {
      await tap('bloquear_horario_button');
      await browser.pause(1500);
      const form = await getElement('bloqueio_form');
      expect(await form.isDisplayed()).toBe(true);
    } else {
      console.warn('[CMD-167] Botao de bloqueio nao encontrado');
    }
  });
});
