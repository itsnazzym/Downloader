const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
const path = require('node:path');

const shared = path.join(__dirname, '../../extension/shared');
const read = (name) => fs.readFileSync(path.join(shared, name), 'utf8').replace(/\r\n/g, '\n');
const panel = read('feed_panel.js');
const html = read('feed_panel.html');
const css = read('feed_panel.css');
const content = read('content.js');

function loadPreview() {
  const context = { self: {}, URL };
  context.self = context;
  vm.createContext(context);
  vm.runInContext(read('preview.js'), context);
  // Results cross a vm realm: round-trip them so deepStrictEqual compares plain values.
  const plain = (fn) => (...args) => JSON.parse(JSON.stringify(fn(...args)));
  return { sources: plain(context.MDPreview.sources), neighbor: context.MDPreview.neighbor, locateContext: plain(context.MDPreview.locateContext) };
}
const MDPreview = loadPreview();

// ── Which sources a preview can play ─────────────────────────────────────────

test('a direct http(s) videoSrc is played by the panel itself', () => {
  assert.deepEqual(MDPreview.sources({ videoSrc: 'https://v16.tiktokcdn.com/video/abc?x=1', url: 'https://www.tiktok.com/@u/video/1' }),
    [{ kind: 'direct', url: 'https://v16.tiktokcdn.com/video/abc?x=1' }]);
});

test('a blob: videoSrc can only be read by the page that made it', () => {
  assert.deepEqual(MDPreview.sources({ videoSrc: 'blob:https://x.com/1234', url: 'https://x.com/u/status/1' }),
    [{ kind: 'page', url: 'blob:https://x.com/1234' }]);
});

test('a page URL is never a media source (this is what used to leave a still image)', () => {
  assert.deepEqual(MDPreview.sources({ url: 'https://www.tiktok.com/@u/video/1', videoSrc: null }), []);
  assert.deepEqual(MDPreview.sources({ url: 'https://x.com/u/status/1' }), []);
  assert.deepEqual(MDPreview.sources(null), []);
});

test('a sniffed media file URL is a direct source, a playlist is not', () => {
  assert.deepEqual(MDPreview.sources({ url: 'https://cdn.example.com/a/clip.mp4?sig=1' }), [{ kind: 'direct', url: 'https://cdn.example.com/a/clip.mp4?sig=1' }]);
  assert.deepEqual(MDPreview.sources({ url: 'https://cdn.example.com/a/index.m3u8' }), []);
});

// ── Previous / next inside the displayed list ────────────────────────────────

test('neighbor steps through the list and stops at both ends', () => {
  const ids = ['a', 'b', 'c'];
  assert.equal(MDPreview.neighbor(ids, 'b', 1), 'c');
  assert.equal(MDPreview.neighbor(ids, 'b', -1), 'a');
  assert.equal(MDPreview.neighbor(ids, 'c', 1), null);
  assert.equal(MDPreview.neighbor(ids, 'a', -1), null);
  assert.equal(MDPreview.neighbor(ids, 'zzz', 1), null);
});

test('locateContext lists the items around the target, nearest first', () => {
  const items = [1, 2, 3, 4, 5].map((n) => ({ id: 'i' + n, url: 'u' + n, pageUrl: 'p' + n, title: 't' + n }));
  const ctx = MDPreview.locateContext(items, 'i3', 5);
  assert.deepEqual(ctx.before.map((i) => i.url), ['u2', 'u1']);
  assert.deepEqual(ctx.after.map((i) => i.url), ['u4', 'u5']);
  assert.deepEqual(MDPreview.locateContext(items, 'i3', 1).after.map((i) => i.url), ['u4']);
  assert.deepEqual(MDPreview.locateContext(items, 'nope', 5), { before: [], after: [] });
});

// ── Panel wiring: a real player, an error message, a way out ─────────────────

test('the preview has a real <video controls> player, prev/next and a fallback to the origin page', () => {
  assert.match(html, /<video id="preview-video-player"[^>]*\bcontrols\b/);
  assert.doesNotMatch(html, /<video id="preview-video-player"[^>]*\bmuted\b/);
  for (const id of ['preview-prev-btn', 'preview-next-btn', 'preview-position', 'preview-error', 'preview-open-btn', 'preview-close-btn']) {
    assert.match(html, new RegExp('id="' + id + '"'), id);
  }
  assert.match(html, /<script src="preview\.js"><\/script>\s*<script src="download_tracker\.js">/);
});

test('failure comes from the media error event, never from a play() rejection', () => {
  assert.match(panel, /previewVideoPlayer\.onerror = function/);
  assert.match(panel, /NotAllowedError/);
  assert.doesNotMatch(panel, /fallbackToImagePreview/);
  assert.doesNotMatch(panel, /isDirectStream/);
});

test('an unplayable direct source falls back to the page, then to a message with the origin page', () => {
  assert.match(panel, /if \(direct\) attach\(direct\.url, viaPage\)/);
  assert.match(panel, /type: 'MD_FETCH_MEDIA'/);
  assert.match(panel, /feedPreviewNoSource/);
  assert.match(panel, /feedPreviewFailed/);
  assert.match(panel, /previewOpenBtn\.addEventListener\('click'/);
});

test('arrow keys step through the preview but leave the video seek keys alone', () => {
  assert.match(panel, /dialog === previewModal && \(event\.key === 'ArrowLeft' \|\| event\.key === 'ArrowRight'\) && event\.target !== previewVideoPlayer/);
});

test('the preview CSS uses theme variables only (no hex colours)', () => {
  const rules = css.split('\n').filter((line) => /^\.preview-(error|open|nav|position)/.test(line));
  assert.ok(rules.length >= 5);
  for (const rule of rules) assert.doesNotMatch(rule, /#[0-9a-fA-F]{3,8}\b/, rule);
});

test('every preview i18n key exists in fr, en and ar', () => {
  for (const lang of ['fr', 'en', 'ar']) {
    const messages = JSON.parse(read('_locales/' + lang + '/messages.json'));
    for (const key of ['feedPreviewOpenPage', 'feedPreviewPrev', 'feedPreviewNext', 'feedPreviewNoSource', 'feedPreviewFailed']) {
      assert.ok(messages[key] && messages[key].message, lang + ' lacks ' + key);
    }
  }
});

// ── content.js: page-side media fetch ────────────────────────────────────────

function between(source, from, to) {
  const start = source.indexOf(from);
  const end = source.indexOf(to, start);
  assert.ok(start >= 0 && end > start, 'cannot slice ' + from);
  return source.slice(start, end);
}
const locateSource = between(content, '  var LOCATE_MAX_STEPS', '  if (api.runtime && api.runtime.onMessage) {');
const deltaSource = between(content, '  function scrollDeltaToReveal', '  function scrollMediaIntoView');

function response(bytes, headers) {
  const lower = {};
  Object.keys(headers).forEach((k) => { lower[k.toLowerCase()] = headers[k]; });
  return { ok: true, headers: { get: (k) => (k.toLowerCase() in lower ? lower[k.toLowerCase()] : null) }, arrayBuffer: async () => new Uint8Array(bytes).buffer };
}

function loadLocate(overrides) {
  const timers = [];
  const context = Object.assign({
    document: { querySelectorAll: () => [] },
    findMediaElement: () => null,
    revealMedia: () => true,
    findScrollableAncestor: () => null,
    setTimeout: (fn) => timers.push(fn),
    btoa: (s) => Buffer.from(s, 'binary').toString('base64'),
    Uint8Array, Promise, Number, String, Array, Math, Error,
  }, overrides);
  vm.createContext(context);
  vm.runInContext(locateSource + '\nthis.fetchMediaAsBase64 = fetchMediaAsBase64; this.locateMediaOnPage = locateMediaOnPage;', context);
  context.timers = timers;
  return context;
}

test('the page hands back the media bytes as base64', async () => {
  const ctx = loadLocate({ fetch: async () => response([1, 2, 3, 250], { 'content-type': 'video/mp4; codecs=avc1' }) });
  const media = await ctx.fetchMediaAsBase64('https://cdn.example.com/v.mp4', 1000);
  assert.equal(media.mime, 'video/mp4');
  assert.deepEqual([...Buffer.from(media.base64, 'base64')], [1, 2, 3, 250]);
});

test('the page refuses odd schemes, oversized files and non-video answers', async () => {
  const ctx = loadLocate({ fetch: async () => response([1, 2, 3, 4], { 'content-type': 'text/html' }) });
  await assert.rejects(ctx.fetchMediaAsBase64('javascript:alert(1)', 1000), /bad_url/);
  await assert.rejects(ctx.fetchMediaAsBase64('file:///etc/passwd', 1000), /bad_url/);
  await assert.rejects(ctx.fetchMediaAsBase64('https://x.example/page', 1000), /not_video/);
  const big = loadLocate({ fetch: async () => response([1, 2, 3, 4], { 'content-type': 'video/mp4', 'content-length': '9999' }) });
  await assert.rejects(big.fetchMediaAsBase64('https://x.example/v.mp4', 1000), /too_large/);
});

// ── content.js: reliable scrolling to the video ──────────────────────────────

test('scroll delta centres the card in the free area and never skips a nearby card', () => {
  const ctx = { Math };
  vm.createContext(ctx);
  vm.runInContext(deltaSource + '\nthis.delta = scrollDeltaToReveal;', ctx);
  const delta = ctx.delta;
  // View 64..917 (sticky header 64): free area 853px, card 302px tall.
  assert.equal(delta({ top: 728, height: 302 }, 64, 917), 728 - 64 - (853 - 302) / 2); // partly visible at the bottom
  assert.notEqual(delta({ top: 300, height: 302 }, 64, 917), 0); // close to centre: still moves, no dead zone
  assert.ok(delta({ top: 2000, height: 302 }, 64, 917) > 0); // far below
  assert.ok(delta({ top: -900, height: 302 }, 64, 917) < 0); // far above
  assert.equal(delta({ top: 500, height: 1200 }, 64, 917), 500 - 64 - 8); // taller than the view: its top under the header
});

test('a rendered card is revealed straight away', () => {
  const card = {};
  const revealed = [];
  const ctx = loadLocate({ findMediaElement: () => card, revealMedia: (el) => { revealed.push(el); return true; } });
  let found = null;
  ctx.locateMediaOnPage({ url: 'u' }, null, (f) => { found = f; });
  assert.equal(found, true);
  assert.deepEqual(revealed, [card]);
});

test('a card the page has not rendered is scrolled towards until it appears, then revealed', () => {
  const host = { scrollTop: 1000, clientHeight: 1000 };
  const anchor = { id: 'anchor' };
  const target = { id: 'target' };
  let rendered = false;
  const revealed = [];
  const ctx = loadLocate({
    document: { querySelectorAll: () => [{ href: 'https://t.example/a/1' }] },
    findMediaElement: (item) => (item.url === 'https://t.example/a/1' ? anchor : rendered ? target : null),
    findScrollableAncestor: () => host,
    revealMedia: (el) => { revealed.push(el); return true; },
  });
  let found = null;
  const context = { before: [{ url: 'https://t.example/a/1' }], after: [] }; // the item before the target is on screen: target is further down
  ctx.locateMediaOnPage({ url: 'https://t.example/a/2' }, context, (f) => { found = f; });
  assert.equal(host.scrollTop, 1800, 'first step moves down by 0.8 viewport');
  host.scrollTop += 0;
  ctx.timers.shift()(); // step 2
  assert.equal(host.scrollTop, 2600);
  rendered = true; // the virtualised list renders it
  ctx.timers.shift()();
  assert.equal(found, true);
  assert.deepEqual(revealed, [target]);
});

test('when the next item is the one on screen, the search goes up', () => {
  const host = { scrollTop: 5000, clientHeight: 1000 };
  const ctx = loadLocate({
    document: { querySelectorAll: () => [{ href: 'https://t.example/a/3' }] },
    findMediaElement: (item) => (item.url === 'https://t.example/a/3' ? {} : null),
    findScrollableAncestor: () => host,
  });
  ctx.locateMediaOnPage({ url: 'https://t.example/a/2' }, { before: [], after: [{ url: 'https://t.example/a/3' }] }, () => {});
  assert.equal(host.scrollTop, 4200);
});

test('no rendered neighbour means no blind scrolling; a never-rendered target restores the scroll position', () => {
  const host = { scrollTop: 300, clientHeight: 800 };
  const noHint = loadLocate({ findScrollableAncestor: () => host });
  let found = null;
  noHint.locateMediaOnPage({ url: 'x' }, { before: [{ url: 'y' }], after: [] }, (f) => { found = f; });
  assert.equal(found, false);
  assert.equal(host.scrollTop, 300);

  const never = loadLocate({
    document: { querySelectorAll: () => [{ href: 'https://t.example/a/1' }] },
    findMediaElement: (item) => (item.url === 'https://t.example/a/1' ? {} : null),
    findScrollableAncestor: () => host,
  });
  found = null;
  never.locateMediaOnPage({ url: 'https://t.example/a/9' }, { before: [{ url: 'https://t.example/a/1' }], after: [] }, (f) => { found = f; });
  let guard = 0;
  while (never.timers.length && guard++ < 200) never.timers.shift()();
  assert.equal(found, false);
  assert.equal(host.scrollTop, 300);
});

test('only the top frame answers a locate request, so a sub-frame cannot win the race with "not found"', () => {
  const handler = between(content, "message.type === 'MD_LOCATE_MEDIA'", "message.type === 'MD_FETCH_MEDIA'");
  assert.match(handler, /window !== window\.top\) return false/);
  assert.match(handler, /return true;/);
  assert.match(panel, /\}, \{ frameId: 0 \}, function \(res\) \{/);
  assert.match(content, /message\.type === 'MD_FETCH_MEDIA'[\s\S]{0,80}window !== window\.top\) return false/);
});

test('the highlight is not skipped when the card is close: no distance threshold in the locate path', () => {
  const locate = between(content, '  function findMediaElement', '  function revealMedia');
  assert.doesNotMatch(locate, /getBoundingClientRect\(\)\.(top|bottom)\s*[<>]=?\s*(window\.)?innerHeight/);
  assert.match(locate, /behavior: 'instant'/);
});
