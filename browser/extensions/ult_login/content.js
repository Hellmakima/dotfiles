(() => {
  'use strict';

  const USER_ID = '3286994';

  const INPUT_XPATH =
    '/html/body/div[1]/div[2]/div[1]/div[3]/div/div[1]/input';

  const FIRST_BUTTON_XPATH =
    '/html/body/div[1]/div[2]/form/strong/div[3]/div[1]/button';

  const SECOND_BUTTON_XPATH =
    '/html/body/div[1]/div[2]/div[3]/div[2]/div[1]/button';

  const find = xpath =>
    document.evaluate(
      xpath,
      document,
      null,
      XPathResult.FIRST_ORDERED_NODE_TYPE,
      null
    ).singleNodeValue;

  const clicked = new WeakSet();

  function visible(el) {
    return el &&
      el.isConnected &&
      el.getClientRects().length > 0 &&
      !el.disabled;
  }

  function setValue(input, value) {
    const setter = Object.getOwnPropertyDescriptor(
      HTMLInputElement.prototype,
      'value'
    ).set;

    setter.call(input, value);

    input.dispatchEvent(
      new Event('input', { bubbles: true })
    );

    input.dispatchEvent(
      new Event('change', { bubbles: true })
    );
  }

  function clickOnce(button) {
    if (!visible(button) || clicked.has(button)) {
      return false;
    }

    clicked.add(button);
    button.click();

    return true;
  }

  let enabled = true;

  chrome.storage.local.get({ enabled: true }, result => {
    enabled = result.enabled;
    if (enabled) advance();
  });

  chrome.storage.onChanged.addListener((changes, area) => {
    if (area === 'local' && changes.enabled) {
      enabled = changes.enabled.newValue;
      if (enabled) advance();
    }
  });

  function advance() {
    if (!enabled) return;
    // Second screen takes priority.
    const second = find(SECOND_BUTTON_XPATH);

    if (visible(second)) {
      clickOnce(second);
      return;
    }

    // First screen.
    const input = find(INPUT_XPATH);
    const first = find(FIRST_BUTTON_XPATH);

    if (!input || !visible(first)) return;

    if (input.value !== USER_ID) {
      setValue(input, USER_ID);
    }

    clickOnce(first);
  }

  let scheduled = false;

  function scheduleAdvance() {
    if (scheduled) return;

    scheduled = true;

    setTimeout(() => {
      scheduled = false;
      advance();
    }, 100);
  }

  const observer = new MutationObserver(scheduleAdvance);

  observer.observe(document.documentElement, {
    childList: true,
    subtree: true,
    attributes: true,
    attributeFilter: [
      'disabled',
      'class',
      'style'
    ]
  });

  // Fallback for pages that update without DOM mutations.
  const interval = setInterval(advance, 500);

  // Initial execution.
  advance();

  // Stop polling after 2 minutes.
  setTimeout(() => {
    clearInterval(interval);
    observer.disconnect();
  }, 120000);

})();