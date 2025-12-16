// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/*
 Trust Vault
 ===========
 A simple vault and escrow contract for:
 - Freelancers (client → freelancer)
 - Online shoppers (buyer → seller)
 - Group savings / chamas (many contributors)

 Built for Scroll (EVM compatible).

 Money is locked safely.
 Disputes can be raised.
 Groups can save and withdraw transparently.
*/

contract TrustVault {

    /* -----------------------------------------------------------
       BASIC VAULT (Freelancers & Online Shoppers)
    ------------------------------------------------------------*/

    address public owner;         // Buyer, client, or vault creator
    address public beneficiary;   // Seller, freelancer, or receiver
    address public disputeResolver;

    uint256 public amount;

    enum VaultStatus {
        Created,
        Funded,
        Released,
        Disputed,
        Refunded
    }

    VaultStatus public status;
    string public disputeReason;

    /*
     Constructor
     ----------
     Owner creates the vault.
     Beneficiary receives funds if conditions are met.
    */
    constructor(address _beneficiary, address _resolver) {
        owner = msg.sender;
        beneficiary = _beneficiary;
        disputeResolver = _resolver;
        status = VaultStatus.Created;
    }

    /*
     Fund vault
     ----------
     Buyer or client sends money.
     Funds are locked safely.
    */
    function fundVault() external payable {
        require(msg.sender == owner, "Only owner can fund");
        require(status == VaultStatus.Created, "Already funded");
        require(msg.value > 0, "Send some ETH");

        amount = msg.value;
        status = VaultStatus.Funded;
    }

    /*
     Release funds
     -------------
     Buyer confirms delivery or work completion.
     Seller or freelancer gets paid.
    */
    function releaseFunds() external {
        require(msg.sender == owner, "Only owner can release");
        require(status == VaultStatus.Funded, "Not funded");

        status = VaultStatus.Released;
        payable(beneficiary).transfer(amount);
    }

    /*
     Raise dispute
     -------------
     Buyer or seller can raise a dispute.
     Used for non-delivery or disagreement.
    */
    function raiseDispute(string calldata _reason) external {
        require(
            msg.sender == owner || msg.sender == beneficiary,
            "Not allowed"
        );
        require(status == VaultStatus.Funded, "Cannot dispute");

        disputeReason = _reason;
        status = VaultStatus.Disputed;
    }

    /*
     Resolve dispute - pay seller
    */
    function resolveToBeneficiary() external {
        require(msg.sender == disputeResolver, "Only resolver");
        require(status == VaultStatus.Disputed, "No dispute");

        status = VaultStatus.Released;
        payable(beneficiary).transfer(amount);
    }

    /*
     Resolve dispute - refund buyer
    */
    function resolveToOwner() external {
        require(msg.sender == disputeResolver, "Only resolver");
        require(status == VaultStatus.Disputed, "No dispute");

        status = VaultStatus.Refunded;
        payable(owner).transfer(amount);
    }

    /* -----------------------------------------------------------
       GROUP SAVINGS / CHAMA VAULT
    ------------------------------------------------------------*/

    address public groupAdmin;               // Group leader
    mapping(address => uint256) public contributions;
    address[] public members;
    uint256 public groupBalance;
    bool public groupActive;

    /*
     Create group savings vault
     --------------------------
     Admin starts a group vault.
    */
    function createGroupVault() external {
        require(!groupActive, "Group already active");

        groupAdmin = msg.sender;
        groupActive = true;
    }

    /*
     Contribute to group savings
     ---------------------------
     Members send money to the group vault.
    */
    function contribute() external payable {
        require(groupActive, "Group not active");
        require(msg.value > 0, "Send some ETH");

        if (contributions[msg.sender] == 0) {
            members.push(msg.sender);
        }

        contributions[msg.sender] += msg.value;
        groupBalance += msg.value;
    }

    /*
     Withdraw group funds
     --------------------
     Admin withdraws money for approved group use.
     */
    function withdrawGroupFunds(address payable _to, uint256 _amount) external {
        require(msg.sender == groupAdmin, "Only admin");
        require(_amount <= groupBalance, "Not enough funds");

        groupBalance -= _amount;
        _to.transfer(_amount);
    }

    /*
     View number of group members
    */
    function getMemberCount() external view returns (uint256) {
        return members.length;
    }
}

