// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {FHE, euint256, ebool, externalEuint256} from "@fhevm/solidity/lib/FHE.sol";
import {SepoliaConfig} from "@fhevm/solidity/config/ZamaConfig.sol";

/// @title ConfidentialArtifactRegistry
/// @notice Manage artifacts with encrypted "edit-role" checks. Roles are stored encrypted.
///         Users submit encrypted role values; FHE equality enforces access invisibly.
contract ConfidentialArtifactRegistry is ZamaEthereumConfig {
    address public owner;

    struct Artifact {
        euint256 content;
        euint256 editRole;
        bool exists;
    }

    mapping(uint256 => Artifact) private _artifacts;

    event ArtifactRegistered(uint256 indexed artifactId, address indexed by);
    event ArtifactEdited(uint256 indexed artifactId, address indexed by);
    event ArtifactRoleUpdated(uint256 indexed artifactId, address indexed by);
    event ArtifactPublished(uint256 indexed artifactId, address indexed by);
    event AccessGrantedToContent(uint256 indexed artifactId, address indexed to);

    modifier onlyOwner() {
        require(msg.sender == owner, "not owner");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    /// @notice Register new artifact with encrypted content and role
    function registerArtifact(
        uint256 artifactId,
        externalEuint256 externalContent,
        externalEuint256 externalEditRole,
        bytes calldata proof
    ) external onlyOwner {
        require(!_artifacts[artifactId].exists, "artifact exists");

        euint256 contentHandle = FHE.fromExternal(externalContent, proof);
        euint256 roleHandle = FHE.fromExternal(externalEditRole, proof);

        _artifacts[artifactId] = Artifact({
            content: contentHandle,
            editRole: roleHandle,
            exists: true
        });

        FHE.allowThis(contentHandle);
        FHE.allow(contentHandle, owner);
        FHE.allowThis(roleHandle);
        FHE.allow(roleHandle, owner);

        emit ArtifactRegistered(artifactId, msg.sender);
    }

    /// @notice Edit artifact content — only if encrypted role matches stored edit role
    function editArtifact(
        uint256 artifactId,
        externalEuint256 externalCallerRole,
        externalEuint256 externalNewContent,
        bytes calldata proof
    ) external {
        require(_artifacts[artifactId].exists, "unknown artifact");

        euint256 callerRole = FHE.fromExternal(externalCallerRole, proof);
        euint256 newContent = FHE.fromExternal(externalNewContent, proof);

        // Hidden equality check
        ebool canEdit = FHE.eq(callerRole, _artifacts[artifactId].editRole);

        // Select newContent if allowed; otherwise keep old content (FHE-protected)
        euint256 updatedContent = FHE.select(canEdit, newContent, _artifacts[artifactId].content);

        _artifacts[artifactId].content = updatedContent;

        FHE.allowThis(updatedContent);
        FHE.allow(updatedContent, msg.sender);
        FHE.allow(updatedContent, owner);

        emit ArtifactEdited(artifactId, msg.sender);
    }

    /// @notice Owner can update encrypted edit-role for an artifact
    function updateArtifactRole(
        uint256 artifactId,
        externalEuint256 externalNewRole,
        bytes calldata proof
    ) external onlyOwner {
        require(_artifacts[artifactId].exists, "unknown artifact");

        euint256 newRole = FHE.fromExternal(externalNewRole, proof);
        _artifacts[artifactId].editRole = newRole;

        FHE.allowThis(newRole);
        FHE.allow(newRole, owner);

        emit ArtifactRoleUpdated(artifactId, msg.sender);
    }

    /// @notice Get encrypted content handle
    function getContentHandle(uint256 artifactId) external view returns (bytes32) {
        require(_artifacts[artifactId].exists, "unknown artifact");
        return FHE.toBytes32(_artifacts[artifactId].content);
    }

    /// @notice Make artifact content publicly decryptable
    function publishContent(uint256 artifactId) external onlyOwner {
        require(_artifacts[artifactId].exists, "unknown artifact");
        FHE.makePubliclyDecryptable(_artifacts[artifactId].content);
        emit ArtifactPublished(artifactId, msg.sender);
    }

    /// @notice Grant another address permission to decrypt/use the encrypted content
    function grantAccessToContent(uint256 artifactId, address to) external onlyOwner {
        require(_artifacts[artifactId].exists, "unknown artifact");
        require(to != address(0), "invalid address");
        FHE.allow(_artifacts[artifactId].content, to);
        emit AccessGrantedToContent(artifactId, to);
    }

    /// @notice Return encrypted role handle (debug only)
    function getEditRoleHandle(uint256 artifactId) external view onlyOwner returns (bytes32) {
        require(_artifacts[artifactId].exists, "unknown artifact");
        return FHE.toBytes32(_artifacts[artifactId].editRole);
    }
}
