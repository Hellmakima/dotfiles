const xpaths = [
    "/html/body/div[2]/div/div[4]/div[4]/div[2]/div[2]/button[3]",
    "/html/body/div[1]/div/div[4]/div[4]/div[2]/div[2]/button[3]",
    "/html/body/div[1]/div/div[4]/div[4]/div[2]/div[2]/div[2]/div/button",
    "/html/body/div[2]/div/div[4]/div[4]/div[2]/div[2]/button[2]",
];


const slowXPath =
    "/html/body/div[1]/div/div[4]/div[4]/div[2]/div[2]/button[2]";

let lastSlowCheck = 0;

function getElementByXPath(xpath) {
    return document.evaluate(
        xpath,
        document,
        null,
        XPathResult.FIRST_ORDERED_NODE_TYPE,
        null
    ).singleNodeValue;
}

async function loop() {
    while (true) {
        // Check normal XPaths every second
        for (const xpath of xpaths) {
            const el = getElementByXPath(xpath);
            if (el) {
                el.click();
                break;
            }
        }

        // Check button[2] every 7 seconds
        const now = Date.now();
        if (now - lastSlowCheck >= 7000) {
            lastSlowCheck = now;

            const el = getElementByXPath(slowXPath);
            if (el) {
                el.click();
            }
        }

        await new Promise(resolve => setTimeout(resolve, 1000));
    }
}

loop();