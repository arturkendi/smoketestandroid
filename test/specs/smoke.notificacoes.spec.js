// CMD-308 | CMD-310 | CMD-334
const { getElement, tap, elementExists, doLogin, resetToLogin } = require('../../helpers/appHelper');

describe('SMOKE | Notificacoes — CMD-308 / CMD-310 / CMD-334', () => {

  before(async () => {
    await resetToLogin();
    await doLogin();
  });

  it('[CMD-308] Icone de notificacoes esta visivel na home', async () => {
    const icon = await getElement('notification_icon');
    expect(await icon.isDisplayed()).toBe(true);
  });

  it('[CMD-308] Tela de notificacoes carrega sem crash', async () => {
    const hasMenu = await elementExists('menu_notificacoes');
    if (hasMenu) {
      await tap('menu_notificacoes');
    } else {
      await tap('notification_icon');
    }
    await browser.pause(2000);

    const screen = await getElement('notificacoes_screen');
    expect(await screen.isDisplayed()).toBe(true);
  });

  it('[CMD-310] Sem erro de rota ao abrir tela de notificacoes', async () => {
    const routeError = await $('//*[contains(@text,"route") or contains(@text,"RouteException") or contains(@text,"Exception")]');
    expect(await routeError.isExisting()).toBe(false);
  });

  it('[CMD-334] Construcao da tela de notificacoes nao exibe tela em branco', async () => {
    const hasContent = await elementExists('notificacoes_screen');
    expect(hasContent).toBe(true);
  });
});
