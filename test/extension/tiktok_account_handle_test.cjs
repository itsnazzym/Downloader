const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
const path = require('node:path');

const read = (file) =>
  fs.readFileSync(path.join(__dirname, '../../extension/shared', file), 'utf8').replace(/\r\n/g, '\n');
const content = read('content.js');
const connection = read('connection.js');

function slice(source, from, to) {
  const start = source.indexOf(from);
  const end = source.indexOf(to, start);
  assert.ok(start >= 0 && end > start, `${from.trim()} is present`);
  return source.slice(start, end);
}

function loadHandleReader(scope) {
  const state = { textContent: JSON.stringify({ __DEFAULT_SCOPE__: scope }) };
  const context = { document: { getElementById: () => state } };
  vm.createContext(context);
  vm.runInContext(
    `${slice(content, '  function tikTokLoggedInHandle()', '  async function listTikTokCollectionsFromApi')}\nthis.read = tikTokLoggedInHandle;`,
    context,
  );
  return context.read;
}

test('the handle is the logged-in user, never the viewed profile', () => {
  const read = loadHandleReader({
    'webapp.app-context': { user: { uniqueId: 'Me.Account', secUid: 'a' } },
    'webapp.user-detail': { userInfo: { user: { uniqueId: 'someone.else' } } },
  });
  assert.equal(read(), 'me.account');
});

test('the handle is empty when nobody is logged in or the page has no state', () => {
  assert.equal(loadHandleReader({ 'webapp.app-context': {} })(), '');
  assert.equal(loadHandleReader({})(), '');
  const context = { document: { getElementById: () => null } };
  vm.createContext(context);
  vm.runInContext(
    `${slice(content, '  function tikTokLoggedInHandle()', '  async function listTikTokCollectionsFromApi')}\nthis.read = tikTokLoggedInHandle;`,
    context,
  );
  assert.equal(context.read(), '');
});

function loadSender() {
  const sent = [];
  const context = {
    isConnected: true,
    socket: { readyState: 1, send: (value) => sent.push(JSON.parse(value)) },
    WebSocket: { OPEN: 1 },
    logDiag: () => {},
    console,
  };
  vm.createContext(context);
  vm.runInContext(
    `${slice(
      connection,
      '  function sendTikTokCollectionsToApp(',
      "      console.warn('Failed to send TikTok collections to app', e);",
    )}      console.warn('Failed to send TikTok collections to app', e);\n      return false;\n    }\n  }\nthis.send = sendTikTokCollectionsToApp;`,
    context,
  );
  return { send: context.send, sent };
}

test('the sync message carries accountHandle only when there is one', () => {
  const { send, sent } = loadSender();
  send([{ id: 'c' }], true, 7, 'me.account');
  send([{ id: 'c' }], true, 8, '');
  send([{ id: 'c' }], true, 9);
  assert.equal(sent[0].accountHandle, 'me.account');
  assert.equal('accountHandle' in sent[1], false);
  assert.equal('accountHandle' in sent[2], false);
  assert.equal(sent[0].requestId, 7);
});

test('the handle travels from the page result to the app', () => {
  const sync = slice(connection, '  function syncTikTokCollections(', '  function sendTikTokCollectionsToApp(');
  assert.match(sync, /res\.collectionListComplete,\s*requestId,\s*res\.accountHandle/);
  assert.match(connection, /message\.collectionListComplete,\s*message\.requestId,\s*message\.accountHandle/);
  assert.match(content, /collectionListComplete: res\.collectionListComplete,\s*accountHandle: res\.accountHandle/);
  assert.match(content, /collectionListComplete: collectionListComplete,\s*accountHandle: tikTokLoggedInHandle\(\)/);
});
