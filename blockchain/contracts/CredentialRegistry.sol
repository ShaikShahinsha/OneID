// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/**
 * @title CredentialRegistry
 * @author ChainForge
 * @notice Stores cryptographic proofs of issued KYC credentials.
 * @dev Personal information is NEVER stored on-chain.
 */
contract CredentialRegistry {

    struct Credential {
        string credentialId;
        bytes32 credentialHash;
        address issuer;
        uint256 issuedAt;
        bool revoked;
        bool exists;
    }

    address public owner;

    mapping(string => Credential) private credentials;

    event CredentialIssued(
        string credentialId,
        bytes32 credentialHash,
        address issuer,
        uint256 issuedAt
    );

    event CredentialRevoked(
        string credentialId,
        uint256 revokedAt
    );

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can perform this operation");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    /**
     * Issue new credential
     */
    function issueCredential(
        string memory credentialId,
        bytes32 credentialHash
    ) external onlyOwner {

        require(
            !credentials[credentialId].exists,
            "Credential already exists"
        );

        credentials[credentialId] = Credential({
            credentialId: credentialId,
            credentialHash: credentialHash,
            issuer: msg.sender,
            issuedAt: block.timestamp,
            revoked: false,
            exists: true
        });

        emit CredentialIssued(
            credentialId,
            credentialHash,
            msg.sender,
            block.timestamp
        );
    }

    /**
     * Verify credential hash
     */
    function verifyCredential(
        string memory credentialId,
        bytes32 credentialHash
    )
        external
        view
        returns(bool)
    {
        Credential memory credential =
            credentials[credentialId];

        if(!credential.exists)
            return false;

        if(credential.revoked)
            return false;

        return credential.credentialHash == credentialHash;
    }

    /**
     * Revoke credential
     */
    function revokeCredential(
        string memory credentialId
    )
        external
        onlyOwner
    {

        require(
            credentials[credentialId].exists,
            "Credential not found"
        );

        require(
            !credentials[credentialId].revoked,
            "Already revoked"
        );

        credentials[credentialId].revoked = true;

        emit CredentialRevoked(
            credentialId,
            block.timestamp
        );
    }

    /**
     * Returns complete credential metadata
     */
    function getCredential(
        string memory credentialId
    )
        external
        view
        returns(
            string memory,
            bytes32,
            address,
            uint256,
            bool
        )
    {

        Credential memory credential =
            credentials[credentialId];

        require(
            credential.exists,
            "Credential not found"
        );

        return (
            credential.credentialId,
            credential.credentialHash,
            credential.issuer,
            credential.issuedAt,
            credential.revoked
        );
    }

    /**
     * Check revoked status
     */
    function isRevoked(
        string memory credentialId
    )
        external
        view
        returns(bool)
    {
        return credentials[credentialId].revoked;
    }
}