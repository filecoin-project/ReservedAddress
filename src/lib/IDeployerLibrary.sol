// SPDX-License-Identifier: Apache-2.0 OR MIT
pragma solidity ^0.8.36;

import {IDeployer} from "../interfaces/IDeployer.sol";

address constant DEPLOYER_CREATOR = 0x649Af48397ef820e67Ac37dec76A165Ca0D77c18;
IDeployer constant DEPLOYER = IDeployer(0x0000000000989e853377a8E4F738f23328418A2C);

library IDeployerLibrary {
    function ownerOf(IDeployer deployer, address reserved) internal view returns (address owner) {
        return deployer.ownerOf(uint256(uint160(reserved)));
    }

    function getApproved(IDeployer deployer, address owned) internal view returns (address owner) {
        return deployer.getApproved(uint256(uint160(owned)));
    }
}
