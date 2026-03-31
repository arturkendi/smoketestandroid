// wdio.conf.js
// Device: 9872ff90 | Appium UiAutomator2 | Sprint 3 CLYVO MED

if (!process.env.ANDROID_HOME && !process.env.ANDROID_SDK_ROOT) {
  process.env.ANDROID_HOME = 'C:\\Users\\Artur\\AppData\\Local\\Android\\Sdk';
  process.env.ANDROID_SDK_ROOT = process.env.ANDROID_HOME;
}

const path = require('path');

exports.config = {
  // ── Runner ──────────────────────────────────────────────
  runner: 'local',
  port: 4723,
  hostname: '127.0.0.1',
  path: '/',

  // ── Specs ───────────────────────────────────────────────
  specs: ['./test/specs/**/*.spec.js'],
  exclude: [],
  suites: {
    login:         ['./test/specs/smoke.login.spec.js'],
    consultas:     ['./test/specs/smoke.consultas.spec.js'],
    reagendamento: ['./test/specs/smoke.reagendamento.spec.js'],
    home:          ['./test/specs/smoke.home.spec.js'],
    notificacoes:  ['./test/specs/smoke.notificacoes.spec.js'],
    pacientes:     ['./test/specs/smoke.pacientes.spec.js'],
    ia:            ['./test/specs/smoke.ia.spec.js'],
    conta:         ['./test/specs/smoke.minha-conta.spec.js'],
    faq:           ['./test/specs/smoke.faq.spec.js'],
  },

  // ── Capabilities ────────────────────────────────────────
  maxInstances: 1,
  capabilities: [{
    platformName: 'Android',
    'appium:deviceName': '9872ff90',
    'appium:udid': '9872ff90',
    'appium:automationName': 'UiAutomator2',
    'appium:platformVersion': '13.0',
    'appium:appPackage': 'solutions.clyvo.mobile.qa',
    'appium:appActivity': 'solutions.clyvo.mobile.MainActivity',
    'appium:app': require('path').resolve('./apk/CLYVO_MED_V1.0.029_qa.apk'),
    'appium:noReset': true,
    'appium:fullReset': false,
    'appium:autoGrantPermissions': true,
    'appium:newCommandTimeout': 300,
    'appium:adbExecTimeout': 30000,
    'appium:uiautomator2ServerLaunchTimeout': 60000,
    'appium:uiautomator2ServerInstallTimeout': 60000,
    'appium:androidDeviceReadyTimeout': 30,
    'appium:disableWindowAnimation': true,
  }],

  // ── Serviços ─────────────────────────────────────────────
  services: [
    ['appium', {
      command: 'C:\\Users\\Artur\\AppData\\Roaming\\npm\\appium.cmd',
      args: {
        address: '127.0.0.1',
        port: 4723,
        relaxedSecurity: true,
        log: './logs/appium.log',
      }
    }]
  ],

  // ── Framework ────────────────────────────────────────────
  framework: 'mocha',
  mochaOpts: {
    ui: 'bdd',
    timeout: 90000,
    retries: 1,
  },

  // ── Reporters ────────────────────────────────────────────
  reporters: [
    'spec',
    ['allure', {
      outputDir: './allure-results',
      disableWebdriverStepsReporting: false,
      disableWebdriverScreenshotsReporting: false,
    }]
  ],

  // ── Hooks ────────────────────────────────────────────────
  before: async function () {
    await browser.activateApp('solutions.clyvo.mobile.qa');
    await browser.pause(2000);
  },

  afterTest: async function (test, context, { error }) {
    if (error) {
      await browser.takeScreenshot();
    }
  },

  onComplete: function () {
    console.log('\n Smoke tests concluidos — Device 9872ff90');
  }
};
