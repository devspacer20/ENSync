/**
 * @file sync.test.js
 * @brief Unit tests for the Clock offset and drift correction.
 */

import test from 'node:test';
import assert from 'node:assert/strict';
import * as clockModule from '../src/sync/clock.js';

test('clock module loads', () => {
    assert.ok(clockModule);
    // TODO: add test cases.
});
