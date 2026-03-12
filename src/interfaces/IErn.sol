// SPDX-License-Identifier: MIT
pragma solidity ^0.8.25;

interface IErn {
    struct UserInfo {
        uint256 depositTimestamp;
        uint256 lastCumulativeRewardPerShare;
        uint256 rewardClaimed;
    }

    event Deposit(address indexed user, uint256 amount);
    event Withdraw(address indexed user, uint256 amountAfterFee, uint256 fee);
    event YieldClaimed(address indexed user, uint256 amount);
    event Harvest(uint256 yieldAmount, uint256 rewardReceived, uint256 protocolFee, uint256 cumulativeRewardPerShare);
    event FeeUpdated(uint256 newFee);
    event MinYieldAmountUpdated(uint256 newMinYieldAmount);
    event HarvestTimePeriodUpdated(uint256 newHarvestTimePeriod);
    event HarvesterUpdated(address indexed harvester, bool status);
}
