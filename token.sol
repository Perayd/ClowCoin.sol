// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/*
  ClowCoin (CLOW)
  Simple, audited-style ERC20 with owner-controlled mint & burn.
  - Uses OpenZeppelin interfaces (import paths shown)
  - Initial supply minted to deployer
  - Owner (deployer) can mint and burn
  - Decimals = 18
*/

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract ClowCoin is ERC20, Ownable {
    uint8 private constant _DECIMALS = 18;
    uint256 public constant MAX_SUPPLY = type(uint256).max; // adjustable if you want a cap

    constructor(string memory name_, string memory symbol_, uint256 initialSupply) ERC20(name_, symbol_) {
        // initialSupply is assumed to be provided in whole tokens (not in wei) so we multiply by 10**decimals
        _mint(msg.sender, initialSupply * (10 ** uint256(_DECIMALS)));
    }

    /// @notice decimals override (optional)
    function decimals() public pure override returns (uint8) {
        return _DECIMALS;
    }

    /// @notice Owner-only minting (use with caution)
    function mint(address to, uint256 amount) external onlyOwner {
        _mint(to, amount);
    }

    /// @notice Owner-only burn from an address (address must have approved owner or be owner)
    function burn(address from, uint256 amount) external onlyOwner {
        _burn(from, amount);
    }
}
