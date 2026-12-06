// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Crowdfunding {
    enum Tier {
        None,
        Supporter,
        Patron,
        Founder
    }

    struct Campaign {
        uint256 id;
        address payable creator;
        string title;
        uint256 goalAmount;
        uint256 deadline;
        uint256 totalRaised;
        bool withdrawn;
        bool exists;
    }

    uint256 public campaignCount;
    mapping(uint256 => Campaign) public campaigns;
    mapping(uint256 => mapping(address => uint256)) public contributions;

    // Tier thresholds (in wei)
    uint256 public constant SUPPORTER_MIN = 0.01 ether;
    uint256 public constant PATRON_MIN = 0.05 ether;
    uint256 public constant FOUNDER_MIN = 0.1 ether;

    // Custom errors
    error InvalidGoal();
    error InvalidDuration();
    error CampaignDoesNotExist();
    error CampaignEnded();
    error CampaignStillActive();
    error ZeroContribution();
    error NotCreator();
    error AlreadyWithdrawn();
    error GoalNotReached();
    error GoalAlreadyReached();
    error NothingToRefund();
    error TransferFailed();

    // Events
    event CampaignCreated(
        uint256 indexed campaignId,
        address indexed creator,
        string title,
        uint256 goalAmount,
        uint256 deadline
    );
    event ContributionMade(
        uint256 indexed campaignId,
        address indexed contributor,
        uint256 amount,
        uint256 newTotalRaised,
        Tier tier
    );
    event FundsWithdrawn(
        uint256 indexed campaignId,
        address indexed creator,
        uint256 amount
    );
    event RefundClaimed(
        uint256 indexed campaignId,
        address indexed contributor,
        uint256 amount
    );

    modifier campaignExists(uint256 _campaignId) {
        if (!campaigns[_campaignId].exists) revert CampaignDoesNotExist();
        _;
    }

    /// @notice Creates a new crowdfunding campaign
    function createCampaign(
        string calldata _title,
        uint256 _goalAmount,
        uint256 _durationInSeconds
    ) external returns (uint256 campaignId) {
        if (_goalAmount == 0) revert InvalidGoal();
        if (_durationInSeconds == 0) revert InvalidDuration();

        campaignCount++;
        campaignId = campaignCount;
        uint256 deadline = block.timestamp + _durationInSeconds;

        campaigns[campaignId] = Campaign({
            id: campaignId,
            creator: payable(msg.sender),
            title: _title,
            goalAmount: _goalAmount,
            deadline: deadline,
            totalRaised: 0,
            withdrawn: false,
            exists: true
        });

        emit CampaignCreated(
            campaignId,
            msg.sender,
            _title,
            _goalAmount,
            deadline
        );
    }

    /// @notice Contributes test ETH to an active campaign
    function contribute(uint256 _campaignId)
        external
        payable
        campaignExists(_campaignId)
    {
        Campaign storage c = campaigns[_campaignId];
        if (block.timestamp > c.deadline) revert CampaignEnded();
        if (msg.value == 0) revert ZeroContribution();

        c.totalRaised += msg.value;
        contributions[_campaignId][msg.sender] += msg.value;

        Tier currentTier = getTierForAmount(contributions[_campaignId][msg.sender]);

        emit ContributionMade(
            _campaignId,
            msg.sender,
            msg.value,
            c.totalRaised,
            currentTier
        );
    }

    /// @notice Returns the total ETH balance held by this contract
    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }

    /// @notice Returns key details and progress for a specific campaign
    function getCampaignDetails(uint256 _campaignId)
        external
        view
        campaignExists(_campaignId)
        returns (
            address creator,
            string memory title,
            uint256 goalAmount,
            uint256 totalRaised,
            uint256 deadline,
            bool withdrawn,
            bool goalReached
        )
    {
        Campaign storage c = campaigns[_campaignId];
        return (
            c.creator,
            c.title,
            c.goalAmount,
            c.totalRaised,
            c.deadline,
            c.withdrawn,
            c.totalRaised >= c.goalAmount
        );
    }

    /// @notice Returns a contributor's total contribution and earned tier for a campaign
    function getContributorInfo(uint256 _campaignId, address _contributor)
        external
        view
        campaignExists(_campaignId)
        returns (uint256 amountContributed, Tier tier)
    {
        amountContributed = contributions[_campaignId][_contributor];
        tier = getTierForAmount(amountContributed);
    }

    /// @notice Withdraws raised funds to the campaign creator once the goal is reached
    function withdrawFunds(uint256 _campaignId)
        external
        campaignExists(_campaignId)
    {
        Campaign storage c = campaigns[_campaignId];
        if (msg.sender != c.creator) revert NotCreator();
        if (c.withdrawn) revert AlreadyWithdrawn();
        if (c.totalRaised < c.goalAmount) revert GoalNotReached();

        uint256 amountToWithdraw = c.totalRaised;
        c.withdrawn = true;

        (bool sent, ) = c.creator.call{value: amountToWithdraw}("");
        if (!sent) revert TransferFailed();

        emit FundsWithdrawn(_campaignId, c.creator, amountToWithdraw);
    }

    /// @notice Allows contributors to claim a refund if the deadline passed without reaching the goal
    function claimRefund(uint256 _campaignId)
        external
        campaignExists(_campaignId)
    {
        Campaign storage c = campaigns[_campaignId];
        if (block.timestamp <= c.deadline) revert CampaignStillActive();
        if (c.totalRaised >= c.goalAmount) revert GoalAlreadyReached();

        uint256 contributedAmount = contributions[_campaignId][msg.sender];
        if (contributedAmount == 0) revert NothingToRefund();

        contributions[_campaignId][msg.sender] = 0;

        (bool sent, ) = payable(msg.sender).call{value: contributedAmount}("");
        if (!sent) revert TransferFailed();

        emit RefundClaimed(_campaignId, msg.sender, contributedAmount);
    }

    /// @notice Computes supporter tier based on cumulative contribution in a campaign
    function getTierForAmount(uint256 _amount) public pure returns (Tier) {
        if (_amount >= FOUNDER_MIN) return Tier.Founder;
        if (_amount >= PATRON_MIN) return Tier.Patron;
        if (_amount >= SUPPORTER_MIN) return Tier.Supporter;
        return Tier.None;
    }
}