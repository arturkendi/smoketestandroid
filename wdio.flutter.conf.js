// wdio.flutter.conf.js
// Device: 9872ff90 | Appium Flutter Driver | Sprint 3 CLYVO MED

const path = require('path');

exports.config = {
  runner: 'local',
  port: 4723,
  hostname: '127.0.0.1',
  path: '/',

  specs: ['./test/specs/**/*.spec.js'],

  maxInstances: 1,
  capabilities: [{
    platformName: 'Android',
    'appium:deviceName': '9872ff90',
    'appium:udid': '9872ff90',
    'appium:automationName': 'Flutter',
    'appium:platformVersion': '13.0',
    'appium:app': path.resolve('./apk/CLYVO_MED_V1.0.029_qa.apk'),
    'appium:appPackage': 'solutions.clyvo.mobile.qa',
    'appium:appActivity': 'solutions.clyvo.mobile.MainActivity',
    'appium:noReset': true,
    'appium:autoGrantPermissions': true,
    'appium:newCommandTimeout': 300,
    'appium:retryBackoffTime': 500,
    'appium:maxRetryCount': 3,
  }],

  services: [
    ['appium', {
      command: 'appium',
      args: {
        address: '127.0.0.1',
        port: 4723,
        relaxedSecurity: true,
        log: './logs/appium-flutter.log',
      }
    }]
  ],

  framework: 'mocha',
  mochaOpts: {
    ui: 'bdd',
    timeout: 90000,
    retries: 1,
  },

  reporters: [
    'spec',
    ['allure', {
      outputDir: './allure-results',
    }]
  ],

  before: async function () {
    await browser.activateApp('com.clyvo.med');
    await browser.pause(2000);
  },

  afterTest: async function (test, context, { error }) {
    if (error) {
      await browser.takeScreenshot();
    }
  },
};
