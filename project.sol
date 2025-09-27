// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title Gas Token Contract
 * @dev A simple gas token-like contract to mint, burn and redeem tokens to optimize gas usage.
 */
contract GasToken {

    string public name = "GasToken";
    string public symbol = "GST";
    uint8 public decimals = 18;
    uint256 public totalSupply;

    mapping(address => uint256) public balanceOf;

    event Mint(address indexed user, uint256 amount);
    event Burn(address indexed user, uint256 amount);
    event Redeem(address indexed user, uint256 amount);

    /**
     * @dev Mint gas tokens to the caller.
     * @param amount Number of tokens to mint.
     */
    function mint(uint256 amount) external {
        balanceOf[msg.sender] += amount;
        totalSupply += amount;
        emit Mint(msg.sender, amount);
    }

    /**
     * @dev Burn gas tokens from the caller's balance.
     * @param amount Number of tokens to burn.
     */
    function burn(uint256 amount) external {
        require(balanceOf[msg.sender] >= amount, "Insufficient balance");
        balanceOf[msg.sender] -= amount;
        totalSupply -= amount;
        emit Burn(msg.sender, amount);
    }

    /**
     * @dev Redeem tokens (simulate gas refund logic).
     * In a real gas token, this would trigger a gas refund.
     * Here we just burn tokens as a placeholder.
     * @param amount Number of tokens to redeem.
     */
    function redeem(uint256 amount) external {
        require(balanceOf[msg.sender] >= amount, "Insufficient balance");
        // Simulate gas refund by burning tokens
        balanceOf[msg.sender] -= amount;
        totalSupply -= amount;
        emit Redeem(msg.sender, amount);
    }
}
