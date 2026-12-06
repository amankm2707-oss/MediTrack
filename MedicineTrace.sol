// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MedicineTrace {
    enum Stage { Manufactured, Distributor, Pharmacy, Sold }

    struct Batch {
        string name;
        uint256 mfgDate;
        uint256 expiryDate;
        Stage stage;
        bool recalled;
        bool exists;
    }

    address public admin;
    mapping(address => bool) public manufacturers;
    mapping(address => bool) public handlers;
    mapping(string => Batch) private batches;

    event BatchRegistered(string batchId, string name, address by);
    event StageUpdated(string batchId, Stage newStage, address by, uint256 time);
    event BatchRecalled(string batchId, address by);

    constructor() {
        admin = msg.sender;
        manufacturers[msg.sender] = true;
        handlers[msg.sender] = true;
    }

    modifier onlyAdmin() { require(msg.sender == admin, "Only admin"); _; }
    modifier onlyManufacturer() { require(manufacturers[msg.sender], "Not a manufacturer"); _; }
    modifier onlyHandler() { require(handlers[msg.sender], "Not authorized"); _; }

    function addManufacturer(address a) external onlyAdmin { manufacturers[a] = true; }
    function addHandler(address a) external onlyAdmin { handlers[a] = true; }

    function registerMedicine(string memory id, string memory name, uint256 validDays)
        external onlyManufacturer
    {
        require(!batches[id].exists, "Batch already exists");
        batches[id] = Batch(name, block.timestamp, block.timestamp + validDays * 1 days,
                            Stage.Manufactured, false, true);
        emit BatchRegistered(id, name, msg.sender);
    }

    function updateStage(string memory id) external onlyHandler {
        Batch storage b = batches[id];
        require(b.exists, "Batch not found");
        require(!b.recalled, "Batch recalled");
        require(b.stage != Stage.Sold, "Already sold");
        b.stage = Stage(uint(b.stage) + 1);
        emit StageUpdated(id, b.stage, msg.sender, block.timestamp);
    }

    function recallBatch(string memory id) external onlyAdmin {
        require(batches[id].exists, "Batch not found");
        batches[id].recalled = true;
        emit BatchRecalled(id, msg.sender);
    }

    function verifyMedicine(string memory id) external view returns (string memory) {
        Batch memory b = batches[id];
        if (!b.exists) return "NOT FOUND - possibly fake";
        if (b.recalled) return "RECALLED - do not use";
        if (block.timestamp > b.expiryDate) return "EXPIRED";
        return "GENUINE";
    }

    function getBatchDetails(string memory id) external view
        returns (string memory, uint256, uint256, Stage, bool)
    {
        Batch memory b = batches[id];
        require(b.exists, "Batch not found");
        return (b.name, b.mfgDate, b.expiryDate, b.stage, b.recalled);
    }
}