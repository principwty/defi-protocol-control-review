// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

interface IPriceOracle {
    function getPrice(address asset) external view returns (uint256 priceUsd);
}

contract SimplifiedLendingPool {
    address public admin;
    IPriceOracle public oracle;
    bool public paused;

    mapping(address => mapping(address => uint256)) public deposits;

    event Deposited(address indexed user, address indexed asset, uint256 amount);
    event Withdrawn(address indexed user, address indexed asset, uint256 amount);
    event OracleUpdated(address indexed newOracle);
    event PauseUpdated(bool paused);

    modifier onlyAdmin() {
        require(msg.sender == admin, "not admin");
        _;
    }

    modifier whenNotPaused() {
        require(!paused, "paused");
        _;
    }

    constructor(address initialOracle) {
        admin = msg.sender;
        oracle = IPriceOracle(initialOracle);
    }

    function setOracle(address newOracle) external onlyAdmin {
        require(newOracle != address(0), "zero oracle");
        oracle = IPriceOracle(newOracle);
        emit OracleUpdated(newOracle);
    }

    function setPaused(bool newPaused) external onlyAdmin {
        paused = newPaused;
        emit PauseUpdated(newPaused);
    }

    function deposit(address asset, uint256 amount) external whenNotPaused {
        require(amount > 0, "zero amount");
        deposits[msg.sender][asset] += amount;
        emit Deposited(msg.sender, asset, amount);
    }

    function withdraw(address asset, uint256 amount) external whenNotPaused {
        require(deposits[msg.sender][asset] >= amount, "insufficient balance");
        deposits[msg.sender][asset] -= amount;
        emit Withdrawn(msg.sender, asset, amount);
    }

    function collateralValueUsd(address user, address asset) external view returns (uint256) {
        uint256 priceUsd = oracle.getPrice(asset);
        return deposits[user][asset] * priceUsd;
    }
}

