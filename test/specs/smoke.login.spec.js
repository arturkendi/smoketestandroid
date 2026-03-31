// CMD-198 | CMD-359 | CMD-494
const { getElement, tap, typeText, elementExists, resetToLogin } = require('../../helpers/appHelper');

describe('SMOKE | Login — CMD-198 / CMD-359 / CMD-494', () => {

  beforeEach(async () => {
    await resetToLogin();
  });

  it('[CMD-359] Tela de login carrega sem crash', async () => {
    const emailField = await getElement('email_field');
    expect(await emailField.isDisplayed()).toBe(true);

    const passwordField = await getElement('password_field');
    expect(await passwordField.isDisplayed()).toBe(true);
  });

  it('[CMD-198] Botao de login por biometria esta visivel', async () => {
    const biometricBtn = await getElement('biometric_login_button');
    expect(await biometricBtn.isDisplayed()).toBe(true);
  });

  it('[CMD-198] Ao tocar em biometria, fluxo biometrico e iniciado sem crash', async () => {
    await tap('biometric_login_button');
    await browser.pause(2000);
    const errorScreen = await elementExists('error_screen');
    expect(errorScreen).toBe(false);
  });

  it('[CMD-494] Login com credenciais validas nao retorna erro no servidor', async () => {
    await typeText('email_field', 'smoke@clyvo.com');
    await typeText('password_field', 'Senha@1234');
    await tap('login_submit_button');
    await browser.pause(5000);

    const serverError = await $('//*[contains(@text,"erro no servidor")]');
    expect(await serverError.isExisting()).toBe(false);

    const error500 = await $('//*[contains(@text,"500")]');
    expect(await error500.isExisting()).toBe(false);
  });

  it('[CMD-494] Apos login valido, home e exibida', async () => {
    await typeText('email_field', 'smoke@clyvo.com');
    await typeText('password_field', 'Senha@1234');
    await tap('login_submit_button');
    await browser.pause(5000);

    const homeScreen = await elementExists('home_screen');
    expect(homeScreen).toBe(true);
  });
});
