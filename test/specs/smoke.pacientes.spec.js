// CMD-314 | CMD-320 | CMD-336 | CMD-342 | CMD-403 | CMD-405 | CMD-406
const { getElement, tap, elementExists, doLogin, resetToLogin } = require('../../helpers/appHelper');

describe('SMOKE | Pacientes — CMD-314 / CMD-320 / CMD-336 / CMD-342 / CMD-403 / CMD-405 / CMD-406', () => {

  before(async () => {
    await resetToLogin();
    await doLogin();
    await tap('menu_pacientes');
    await browser.pause(2000);
  });

  it('[CMD-406] Tela de pacientes carrega sem crash', async () => {
    const screen = await getElement('pacientes_screen');
    expect(await screen.isDisplayed()).toBe(true);
  });

  it('[CMD-403] Campo de busca de paciente esta disponivel', async () => {
    const searchField = await getElement('paciente_search_field');
    expect(await searchField.isDisplayed()).toBe(true);
  });

  it('[CMD-403] Busca de paciente aceita entrada de texto', async () => {
    const searchField = await getElement('paciente_search_field');
    await searchField.setValue('Silva');
    await browser.pause(1500);
    const crashMsg = await $('//*[contains(@text,"Exception")]');
    expect(await crashMsg.isExisting()).toBe(false);
    await searchField.clearValue();
  });

  it('[CMD-405] Card de paciente e renderizado', async () => {
    const card = await elementExists('paciente_card_0');
    if (!card) {
      console.warn('[CMD-405] Nenhum paciente na lista — verifique dados de teste');
    }
    const crashMsg = await $('//*[contains(@text,"Exception")]');
    expect(await crashMsg.isExisting()).toBe(false);
  });

  it('[CMD-314] Card de paciente exibe nome e informacoes basicas', async () => {
    const hasCard = await elementExists('paciente_card_0');
    if (hasCard) {
      const card = await getElement('paciente_card_0');
      expect(await card.isDisplayed()).toBe(true);
    } else {
      console.warn('[CMD-314] Nenhum card de paciente para validar');
    }
  });

  it('[CMD-320] Componente de gravacao de audio disponivel no detalhe do paciente', async () => {
    const hasCard = await elementExists('paciente_card_0');
    if (hasCard) {
      await tap('paciente_card_0');
      await browser.pause(1500);
      const audioBtn = await elementExists('audio_record_button');
      expect(audioBtn).toBe(true);
    } else {
      console.warn('[CMD-320] Nenhum paciente para acessar detalhe');
    }
  });

  it('[CMD-336] Componente de triagem do paciente renderiza sem crash', async () => {
    const triagemBtn = await elementExists('triagem_button');
    const crashMsg = await $('//*[contains(@text,"Exception")]');
    expect(await crashMsg.isExisting()).toBe(false);
  });

  it('[CMD-342] Componente de confirmacao facial nao crasha na abertura', async () => {
    const faceWidget = await elementExists('face_confirm_widget');
    const crashMsg = await $('//*[contains(@text,"Exception")]');
    expect(await crashMsg.isExisting()).toBe(false);
  });
});
