// CMD-173 | CMD-178 | CMD-393 | CMD-347 | CMD-349
const { getElement, tap, elementExists, doLogin, resetToLogin } = require('../../helpers/appHelper');

describe('SMOKE | Consultas — CMD-173 / CMD-178 / CMD-393 / CMD-347 / CMD-349', () => {

  before(async () => {
    await resetToLogin();
    await doLogin();
    await tap('menu_consultas');
    await browser.pause(2000);
  });

  it('[CMD-173] Tela de consultas carrega sem crash', async () => {
    const screen = await getElement('consultas_list_screen');
    expect(await screen.isDisplayed()).toBe(true);
  });

  it('[CMD-173] Lista de consultas e renderizada', async () => {
    const list = await getElement('consultas_list');
    expect(await list.isDisplayed()).toBe(true);
  });

  it('[CMD-178] Botao de reagendamento esta disponivel na consulta', async () => {
    const hasConsulta = await elementExists('consulta_item_0');
    if (hasConsulta) {
      await tap('consulta_item_0');
      await browser.pause(1500);
      const btn = await getElement('reagendar_button');
      expect(await btn.isDisplayed()).toBe(true);
    } else {
      console.warn('[CMD-178] Nenhuma consulta disponivel para testar reagendamento');
    }
  });

  it('[CMD-393] Botao de cancelamento esta disponivel na consulta', async () => {
    const hasConsulta = await elementExists('consulta_item_0');
    if (hasConsulta) {
      await tap('consulta_item_0');
      await browser.pause(1500);
      const btn = await getElement('cancelar_button');
      expect(await btn.isDisplayed()).toBe(true);
    } else {
      console.warn('[CMD-393] Nenhuma consulta disponivel para testar cancelamento');
    }
  });

  it('[CMD-347/349] Interface de chamada da consulta nao crasha', async () => {
    const hasConsulta = await elementExists('consulta_item_0');
    if (hasConsulta) {
      await tap('consulta_item_0');
      await browser.pause(1500);
      const callWidget = await elementExists('call_interface_widget');
      const crashMsg = await $('//*[contains(@text,"Exception") or contains(@text,"crash")]');
      expect(await crashMsg.isExisting()).toBe(false);
    }
  });
});
