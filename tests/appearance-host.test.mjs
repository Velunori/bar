import assert from 'node:assert/strict';
import fs from 'node:fs';
import vm from 'node:vm';
import test from 'node:test';
const hostModel = vm.createContext({});
vm.runInContext(fs.readFileSync(new URL('../BarModel.js', import.meta.url), 'utf8'), hostModel);

test('desktop controls leave the rendered strip without changing saved widget order or settings', () => {
    const saved = [{id: 'omarchy.indicators', items: ['Dnd']}, {id: 'velunori.clock'},
        {id: 'omarchy.indicators', alwaysShow: true}, {id: 'omarchy.weather'}];
    const before = JSON.stringify(saved);
    assert.equal(JSON.stringify(hostModel.withoutDesktopControls(saved)), JSON.stringify([saved[1], saved[3]]));
    assert.equal(JSON.stringify(saved), before);
});

test('composite widgets can suppress the host mark with zero without affecting ordinary widgets', () => {
    assert.equal(hostModel.panelIndicatorExtent(0, 72), 0);
    assert.equal(hostModel.panelIndicatorExtent(32, 72), 32);
    for (const hint of [undefined, null, -1, NaN, Infinity]) assert.equal(hostModel.panelIndicatorExtent(hint, 72), 72);
});
