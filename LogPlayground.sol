// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract LogPlayground {
    uint256 private constant SCALE = 1e18;
    uint256 private constant LN2 = 693147180559945309; // ln(2) * 1e18

    function lnTaylorNormalized(uint256 x) public pure returns (int256) {
        require(x > 0, "ln(0)");
        int256 ONE = int256(1e18);

        int256 k = 0;
        while (x >= 2e18) {
            x /= 2;
            k += int256(LN2);
        }
        while (x < 1e18) {
            x *= 2;
            k -= int256(LN2);
        }

        int256 z = int256(x) - ONE;
        int256 num = (z * ONE) / int256(x);

        int256 term = num;
        int256 res = term;
        bool sign = false;

        for (uint8 i = 2; i < 25; i++) {
            term = (term * num) / ONE;
            int256 add = term / int256(int8(i));
            if (sign) res += add;
            else res -= add;
            sign = !sign;
        }

        return res + k;
    }

    // ===============================================================
    // 2️⃣ Продвинутый вариант: log2(x) + умножение на ln(2)
    // ===============================================================
    function lnBinary(uint256 x) public pure returns (int256) {
        return (log2(x) * int256(LN2)) / int256(SCALE);
    }

    function log2(uint256 x) internal pure returns (int256) {
        require(x > 0, "log2(0) undefined");
        uint256 n = mostSignificantBit(x / SCALE);
        uint256 y = x >> n;
        int256 result = int256(n) * int256(SCALE);
        // Newton-Raphson refinement
        for (uint8 i = 0; i < 10; i++) {
            y = (y * y) / SCALE;
            if (y >= 2 * SCALE) {
                y >>= 1;
                result += int256(SCALE >> (i + 1));
            }
        }
        return result;
    }

    function mostSignificantBit(uint256 x) internal pure returns (uint256 r) {
        require(x > 0);
        if (x >= 2 ** 128) {
            x >>= 128;
            r += 128;
        }
        if (x >= 2 ** 64) {
            x >>= 64;
            r += 64;
        }
        if (x >= 2 ** 32) {
            x >>= 32;
            r += 32;
        }
        if (x >= 2 ** 16) {
            x >>= 16;
            r += 16;
        }
        if (x >= 2 ** 8) {
            x >>= 8;
            r += 8;
        }
        if (x >= 2 ** 4) {
            x >>= 4;
            r += 4;
        }
        if (x >= 2 ** 2) {
            x >>= 2;
            r += 2;
        }
        if (x >= 2 ** 1) {
            r += 1;
        }
    }

    // ===============================================================
    // 3️⃣ "Псевдо-индустриальный" вариант — имитация PRBMath (чистый Solidity)
    // ===============================================================
    function lnPRB(uint256 x) public pure returns (int256) {
        require(x > 0, "ln(0) undefined");

        uint256 y = x;
        int256 k = 0;

        // Нормализация к диапазону [1, 2)
        while (y < SCALE) {
            y = (y * 2);
            k -= int256(SCALE);
        }
        while (y >= 2 * SCALE) {
            y = (y / 2);
            k += int256(SCALE);
        }

        // Аппроксимация ln(1 + z) через Тейлор
        int256 z = (int256(y - SCALE) * int256(SCALE)) / int256(y);
        int256 term = z;
        int256 res = term;
        for (uint8 i = 2; i < 20; i++) {
            term = (term * z) / int256(SCALE);
            if (i % 2 == 0) res -= term / int256(uint256(i));
            else res += term / int256(uint256(i));
        }

        // ln(x) = k*ln(2) + ln(y)
        return res + (k * int256(LN2)) / int256(SCALE);
    }

    // ===============================================================
    // 🔍 Тестовые функции для сравнения
    // ===============================================================
    function testAll(
        uint256 x
    )
        external
        pure
        returns (int256 ln_taylor, int256 ln_binary, int256 ln_prb)
    {
        ln_taylor = lnTaylorNormalized(x);
        ln_binary = lnBinary(x);
        ln_prb = lnPRB(x);
    }
}
