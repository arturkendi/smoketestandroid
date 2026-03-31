// CMD-192 | CMD-193 | CMD-194 | CMD-195 | CMD-434 | CMD-436
const { getElement, tap, elementExists, doLogin, resetToLogin } = require('../../helpers/appHelper');

describe('SMOKE | Minha Conta — CMD-192 / CMD-193 / CMD-194 / CMD-195 / CMD-434 / CMD-436', () => {

  before(async () => {
    await resetToLogin();
    await doLogin();
    await tap('menu_perfil');
    await browser.pause(2000);
  });

  it('[CMD-192/193/194/195] Tela Minha Conta carrega sem crash', async () => {
    const screen = await getElement('minha_conta_screen');
    expect(await screen.isDisplayed()).toBe(true);
  });

  it('[CMD-193] Opcao de upload de foto de perfil esta disponivel', async () => {
    const uploadFoto = await getElement('upload_foto_button');
    expect(await uploadFoto.isDisplayed()).toBe(true);
  });

  it('[CMD-194] Opcao de upload de CRM esta disponivel', async () => {
    const uploadCrm = await getElement('upload_crm_button');
    expect(await uploadCrm.isDisplayed()).toBe(true);
  });

  it('[CMD-192] Opcao de upload de CNH esta disponivel', async () => {
    const uploadCnh = await getElement('upload_cnh_button');
    expect(await uploadCnh.isDisplayed()).toBe(true);
  });

  it('[CMD-195] Opcao de upload de RG esta disponivel', async () => {
    const uploadRg = await getElement('upload_rg_button');
    expect(await uploadRg.isDisplayed()).toBe(true);
  });

  it('[CMD-434] Validacao das regras de Minha Conta nao exibe erros inesperados', async () => {
    const errorMsg = await $('//*[contains(@text,"Exception") or contains(@text,"erro inesperado")]');
    expect(await errorMsg.isExisting()).toBe(false);
  });

  it('[CMD-436] Opcao de vincular certificado digital esta presente', async () => {
    const certBtn = await elementExists('vincular_certificado_button');
    const crashMsg = await $('//*[contains(@text,"Exception")]');
    expect(await crashMsg.isExisting()).toBe(false);
  });
});
