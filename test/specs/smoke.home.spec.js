// CMD-152 | CMD-156 | CMD-161 | CMD-143
const { getElement, tap, elementExists, doLogin, resetToLogin } = require('../../helpers/appHelper');

describe('SMOKE | Home — CMD-152 / CMD-156 / CMD-161 / CMD-143', () => {

  before(async () => {
    await resetToLogin();
    await doLogin();
  });

  it('[CMD-161] Menu de navegacao inferior esta visivel', async () => {
    const menu = await getElement('bottom_nav_menu');
    expect(await menu.isDisplayed()).toBe(true);
  });

  it('[CMD-161] Item Consultas no menu esta clicavel', async () => {
    const item = await getElement('menu_consultas');
    expect(await item.isClickable()).toBe(true);
  });

  it('[CMD-161] Item Perfil no menu esta clicavel', async () => {
    const item = await getElement('menu_perfil');
    expect(await item.isClickable()).toBe(true);
  });

  it('[CMD-152] Banner carousel esta visivel na home', async () => {
    const banner = await getElement('home_banner_carousel');
    expect(await banner.isDisplayed()).toBe(true);
  });

  it('[CMD-156] Secao de consultas esta presente na home', async () => {
    const section = await getElement('home_consultas_section');
    expect(await section.isDisplayed()).toBe(true);
  });

  it('[CMD-143] Secao Home Atualizada renderiza sem crash', async () => {
    const homeScreen = await elementExists('home_screen');
    expect(homeScreen).toBe(true);
  });
});
