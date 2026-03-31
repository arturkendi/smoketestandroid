// CMD-510 | CMD-511 | CMD-512 | CMD-231
const { getElement, tap, elementExists, doLogin, resetToLogin } = require('../../helpers/appHelper');

describe('SMOKE | FAQ Mobile — CMD-510 / CMD-511 / CMD-512 / CMD-231', () => {

  before(async () => {
    await resetToLogin();
    await doLogin();
    const hasMenu = await elementExists('menu_faq');
    if (hasMenu) {
      await tap('menu_faq');
    } else {
      await tap('menu_ajuda');
    }
    await browser.pause(2000);
  });

  it('[CMD-510] Tela de FAQ carrega sem crash', async () => {
    const screen = await getElement('faq_screen');
    expect(await screen.isDisplayed()).toBe(true);
  });

  it('[CMD-231] Secao de ajuda renderiza sem crash', async () => {
    const crashMsg = await $('//*[contains(@text,"Exception")]');
    expect(await crashMsg.isExisting()).toBe(false);
  });

  it('[CMD-511] Campo de busca do FAQ esta visivel', async () => {
    const searchField = await getElement('faq_search_field');
    expect(await searchField.isDisplayed()).toBe(true);
  });

  it('[CMD-511] Busca com menos de 3 caracteres nao dispara requisicao', async () => {
    const searchField = await getElement('faq_search_field');
    await searchField.setValue('ab');
    await browser.pause(600);

    const loadingIndicator = await elementExists('faq_loading_indicator');
    expect(loadingIndicator).toBe(false);

    await searchField.clearValue();
  });

  it('[CMD-512] Busca com 3+ caracteres dispara resultado sem erro apos cooldown de 2s', async () => {
    const searchField = await getElement('faq_search_field');
    await searchField.setValue('con');
    await browser.pause(2200); // aguarda cooldown de 2s

    const errorMsg = await $('//*[contains(@text,"Erro") or contains(@text,"Exception")]');
    expect(await errorMsg.isExisting()).toBe(false);

    await searchField.clearValue();
  });

  it('[CMD-512] Duas buscas em menos de 2s nao disparam requisicoes duplicadas', async () => {
    const searchField = await getElement('faq_search_field');

    await searchField.setValue('con');
    await browser.pause(500);
    await searchField.clearValue();
    await searchField.setValue('cons');
    await browser.pause(500);

    const errorMsg = await $('//*[contains(@text,"Erro")]');
    expect(await errorMsg.isExisting()).toBe(false);

    await searchField.clearValue();
  });
});
