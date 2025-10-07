// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {UD60x18, ud} from "@prb/math/src/UD60x18.sol";

contract LogExample {
    function log(UD60x18 x) external pure returns (UD60x18 result) {
        result = x.ln();
    }

    function expExample(UD60x18 x) external pure returns (UD60x18 result) {
        result = x.exp();
    }

    function testExponent()
    external 
    pure 
    returns (bool result1, bool result2, bool result5, bool result50)
    {
        // np.exp(1)
        // Out[9]: 2.718281828459045
        // np.exp(2)
        // Out[10]: 7.38905609893065
        // np.exp(5)
        // Out[11]: 148.4131591025766
        // np.exp(50)
        // Out[13]: 5.184705528587072e+21
        
        UD60x18 x1 = ud(1e18);
        UD60x18 x2 = ud(2e18);
        UD60x18 x5 = ud(5e18);
        UD60x18 x50 = ud(50e18);

        UD60x18 compareValue1 = ud(2718281828459045234);
        UD60x18 compareValue2 = ud(7389056098930650223);
        UD60x18 compareValue5 = ud(148413159102576603240);
        UD60x18 compareValue50 = ud(5184705528587072398999765095466254489380);
        
        result1 = x1.exp() == compareValue1;
        result2 = x2.exp() == compareValue2;
        result5 = x5.exp() == compareValue5;
        result50 = x50.exp() == compareValue50;

    }

    function testLog()
        external
        pure
        returns (bool result1, bool result2, bool result5, bool result50)
    {

    // np.log(1)
    // Out[5]: 0.0
    // np.log(2)
    // Out[6]: 0.6931471805599453
    // np.log(5)
    // Out[7]: 1.6094379124341003
    // np.log(50)
    // Out[8]: 3.912023005428146

        UD60x18 x1 = ud(1e18);
        UD60x18 x2 = ud(2e18);
        UD60x18 x5 = ud(5e18);
        UD60x18 x50 = ud(50e18);

        UD60x18 compareValue1 = ud(0);
        UD60x18 compareValue2 = ud(693147180559945309);
        UD60x18 compareValue5 = ud(1609437912434100365);
        UD60x18 compareValue50 = ud(3912023005428146050);
        
        result1 = x1.ln() == compareValue1;
        result2 = x2.ln() == compareValue2;
        result5 = x5.ln() == compareValue5;
        result50 = x50.ln() == compareValue50;
    }
}
