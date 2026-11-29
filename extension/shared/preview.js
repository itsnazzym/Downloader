(function (root) {
  'use strict';

  var MEDIA_PATH = /\.(mp4|webm|m4v|mov)$/i;

  function isHttp(value) {
    try {
      var protocol = new URL(value).protocol;
      return protocol === 'http:' || protocol === 'https:';
    } catch (e) {
      return false;
    }
  }

  function isMediaFileUrl(value) {
    try {
      return isHttp(value) && MEDIA_PATH.test(new URL(value).pathname);
    } catch (e) {
      return false;
    }
  }

  // Where the bytes of an item can come from, best first. `direct` URLs are given to the panel's own <video>;
  // a `blob:` URL belongs to the page that made it, so only that page can read it. An item's page URL
  // (tiktok.com/@u/video/1, x.com/u/status/1) is never media and is not a source.
  function sources(item) {
    var out = [];
    if (!item) return out;
    var videoSrc = item.videoSrc;
    if (typeof videoSrc === 'string' && videoSrc.indexOf('blob:') === 0) out.push({ kind: 'page', url: videoSrc });
    else if (isHttp(videoSrc)) out.push({ kind: 'direct', url: videoSrc });
    if (isMediaFileUrl(item.url) && item.url !== videoSrc) out.push({ kind: 'direct', url: item.url });
    return out;
  }

  // The id `step` places after `id` in `ids`, or null at either end of the list.
  function neighbor(ids, id, step) {
    var index = ids.indexOf(id);
    if (index < 0) return null;
    var next = index + step;
    return next >= 0 && next < ids.length ? ids[next] : null;
  }

  // The items on each side of `id` in page order, nearest first (`span` at most): whichever of them the page has
  // rendered tells it which way the target lies when the target itself is not rendered.
  function locateContext(items, id, span) {
    var index = items.findIndex(function (item) { return item.id === id; });
    if (index < 0) return { before: [], after: [] };
    function pick(item) {
      return { url: item.url, pageUrl: item.pageUrl, title: item.title, thumbnailUrl: item.thumbnailUrl };
    }
    return {
      before: items.slice(Math.max(0, index - span), index).reverse().map(pick),
      after: items.slice(index + 1, index + 1 + span).map(pick),
    };
  }

  root.MDPreview = { sources: sources, neighbor: neighbor, locateContext: locateContext };
})(typeof self !== 'undefined' ? self : this);
