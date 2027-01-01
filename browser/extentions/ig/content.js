// Functions
function clickVisibleLike() {
  const svgs = document.querySelectorAll('svg[aria-label="Like"], svg[aria-label="Unlike"]');
  for (const svg of svgs) {
    const rect = svg.getBoundingClientRect();
    if (rect.top >= 0 && rect.bottom <= window.innerHeight) {
      svg.closest('button,div[role="button"]').click();
      break;
    }
  }
}

function clickVisibleComment() {
  const svgs = document.querySelectorAll('svg[aria-label="Comment"]');
  for (const svg of svgs) {
    const rect = svg.getBoundingClientRect();
    if (rect.top >= 0 && rect.bottom <= window.innerHeight) {
      svg.closest('button,div[role="button"]').click();
      break;
    }
  }
}

/*
TODO:

add
[...document.querySelectorAll('div[role="button"]')].forEach(el => {
  const rect = el.getBoundingClientRect();
  if (el.innerText.includes("Follow") && rect.top >= 0 && rect.bottom <= window.innerHeight) {
    el.click();
  }
});

*/

function toggleVisibleCaption() {
  const posts = document.querySelectorAll('div[role="button"][aria-disabled="false"]');
  for (const post of posts) {
    const rect = post.getBoundingClientRect();
    if (rect.top >= 0 && rect.bottom <= window.innerHeight) {
      const hiddenSpan = post.querySelector('span[aria-hidden="true"]');
      if (hiddenSpan && hiddenSpan.textContent.includes("… more")) {
        hiddenSpan.click();
      } else {
        post.click();
      }
      break;
    }
  }
}

function toggleReelPlay() {
  const posts = document.querySelectorAll('div[role="button"][aria-disabled="false"]');
  for (const post of posts) {
    const rect = post.getBoundingClientRect();
    if (rect.top >= 0 && rect.bottom <= window.innerHeight) {
      post.click();
      break;
    }
  }
}

function toggleAudioMute() {
  const audioButtons = document.querySelectorAll('svg[aria-label="Audio is muted"], svg[aria-label="Audio is playing"]');
  for (const btn of audioButtons) {
    const rect = btn.getBoundingClientRect();
    if (rect.top >= 0 && rect.bottom <= window.innerHeight) {
      btn.closest('div[role="button"]').click();
      break;
    }
  }
}

function moveVisibleVideo(seconds) {
  document.querySelectorAll('video').forEach(video => {
    const rect = video.getBoundingClientRect();
    if (rect.top >= 0 && rect.bottom <= window.innerHeight) {
      video.currentTime = Math.max(0, Math.min(video.duration, video.currentTime + seconds));
    }
  });
}

function getVisibleVideo() {
  const vw = window.innerWidth || 0;
  const vh = window.innerHeight || 0;
  let best = null;
  let bestArea = 0;
  for (const video of document.querySelectorAll('video')) {
    const rect = video.getBoundingClientRect();
    if (rect.width < 100 || rect.height < 100) continue;
    const style = getComputedStyle(video);
    if (style.display === 'none' || style.visibility === 'hidden' || style.opacity === '0') continue;
    const visibleW = Math.max(0, Math.min(vw, rect.right) - Math.max(0, rect.left));
    const visibleH = Math.max(0, Math.min(vh, rect.bottom) - Math.max(0, rect.top));
    const area = visibleW * visibleH;
    if (area > bestArea) {
      bestArea = area;
      best = video;
    }
  }
  return best;
}

function restartVideo() {
  const video = getVisibleVideo();
  if (!video) return;
  video.currentTime = 0;
  if (video.paused) toggleReelPlay();
}

function scrollReel(direction) {
  const videos = [...document.querySelectorAll('video')].filter(v => v.getBoundingClientRect().height > 0);
  if (!videos.length) {
    window.scrollBy({ top: direction * window.innerHeight * 0.85, behavior: 'smooth' });
    return;
  }
  const center = window.innerHeight / 2;
  const dist = (v) => {
    const r = v.getBoundingClientRect();
    return Math.abs((r.top + r.bottom) / 2 - center);
  };
  let current = 0;
  for (let i = 1; i < videos.length; i++) {
    if (dist(videos[i]) < dist(videos[current])) current = i;
  }
  const target = videos[current + direction];
  if (target) {
    target.scrollIntoView({ behavior: 'smooth', block: 'center' });
  } else {
    window.scrollBy({ top: direction * window.innerHeight * 0.85, behavior: 'smooth' });
  }
}

// Both provided paths differ only at the feed item index:
// section/main/div[1]/div[12]/... and .../div[13]/...
// Wildcard that index so it matches every feed item and survives re-renders.
const HIDE_XPATH = '//section/main/div[1]/*/div/div/div[1]/div/div/div[2]/div/div/div[2]/div/div/div/div[1]/div[2]/div[1]';
const HIDE_STORAGE_KEY = 'igrc_hide_element';
const savedDisplay = new WeakMap();
let hideRetry = null;
let elementHidden = false;
try {
  elementHidden = localStorage.getItem(HIDE_STORAGE_KEY) === '1';
} catch (_) {}

function applyElementHidden(hide) {
  const result = document.evaluate(HIDE_XPATH, document, null, XPathResult.ORDERED_NODE_SNAPSHOT_TYPE, null);
  for (let i = 0; i < result.snapshotLength; i++) {
    const el = result.snapshotItem(i);
    if (hide) {
      if (!savedDisplay.has(el)) {
        savedDisplay.set(el, el.style.getPropertyValue('display'));
        el.style.setProperty('display', 'none', 'important');
      }
    } else if (savedDisplay.has(el)) {
      const prev = savedDisplay.get(el);
      if (prev) el.style.display = prev;
      else el.style.removeProperty('display');
      savedDisplay.delete(el);
    }
  }
}

function toggleElementHidden() {
  elementHidden = !elementHidden;
  try {
    localStorage.setItem(HIDE_STORAGE_KEY, elementHidden ? '1' : '0');
  } catch (_) {}
  applyElementHidden(elementHidden);
}

function startHideObserver() {
  if (!document.documentElement) return;
  if (elementHidden) applyElementHidden(true);
  new MutationObserver(() => {
    if (!elementHidden || hideRetry) return;
    hideRetry = setTimeout(() => {
      hideRetry = null;
      applyElementHidden(true);
    }, 100);
  }).observe(document.documentElement, { childList: true, subtree: true });
}

if (document.documentElement) startHideObserver();
else document.addEventListener('DOMContentLoaded', startHideObserver);

// Keyboard mapping
const swallowed = new Set();

window.addEventListener('keydown', (e) => {
  const target = e.target;
  if (target && (target.isContentEditable || target.closest?.('input, textarea, select, [contenteditable="true"], [role="textbox"]'))) return;

  switch (e.key.toLowerCase()) {
    case 'h': // seek back 5 sec
    case 'arrowleft':
      moveVisibleVideo(-5);
      break;
    case 'l': // seek forward 5 sec
    case 'arrowright':
      moveVisibleVideo(5);
      break;
    case 'j': // next video
      scrollReel(1);
      break;
    case 'k': // prev video
      scrollReel(-1);
      break;
    case ' ': // play/pause reel
      toggleReelPlay();
      break;
    case 'm': // mute/unmute
      toggleAudioMute();
      break;
    case ',': // comment
    case 'c':
      clickVisibleComment();
      break;
    case '.': // like/unlike
      clickVisibleLike();
      break;
    case 'i': // play from beginning
      restartVideo();
      break;
    case 'u': // toggle hidden element
      toggleElementHidden();
      break;
    default:
      return;
  }

  e.preventDefault();
  e.stopImmediatePropagation();
  swallowed.add(e.code);
}, true);

window.addEventListener('keyup', (e) => {
  if (!swallowed.delete(e.code)) return;
  e.preventDefault();
  e.stopImmediatePropagation();
}, true);
