// helpers/appHelper.js
// Utilitarios compartilhados entre todas as specs

const DEVICE_ID = '9872ff90';
const APP_PACKAGE = 'solutions.clyvo.mobile.qa';
const DEFAULT_TIMEOUT = 10000;

async function getElement(key, timeout = DEFAULT_TIMEOUT) {
  const el = await $(`~${key}`);
  await el.waitForDisplayed({ timeout });
  return el;
}

async function tap(key, timeout = DEFAULT_TIMEOUT) {
  const el = await getElement(key, timeout);
  await el.click();
  await browser.pause(500);
}

async function typeText(key, text, timeout = DEFAULT_TIMEOUT) {
  const el = await getElement(key, timeout);
  await el.setValue(text);
}

async function elementExists(key, timeout = 3000) {
  try {
    const el = await $(`~${key}`);
    await el.waitForDisplayed({ timeout });
    return await el.isDisplayed();
  } catch {
    return false;
  }
}

async function resetToLogin() {
  await browser.terminateApp(APP_PACKAGE);
  await browser.pause(1000);
  await browser.activateApp(APP_PACKAGE);
  await browser.pause(2000);
}

async function doLogin(email = 'smoke@clyvo.com', password = 'Senha@1234') {
  await typeText('email_field', email);
  await typeText('password_field', password);
  await tap('login_submit_button');
  await browser.pause(3000);
}

module.exports = {
  DEVICE_ID,
  APP_PACKAGE,
  DEFAULT_TIMEOUT,
  getElement,
  tap,
  typeText,
  elementExists,
  resetToLogin,
  doLogin,
};
