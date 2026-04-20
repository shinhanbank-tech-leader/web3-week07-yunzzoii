// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

contract StackClub {
    address[] members;

    constructor() {
        members.push(msg.sender);
    }

    function isMember (address x) public view returns(bool) {
        for(uint i = 0; i < members.length ; i++) {
            if (members[i] == x) {
                return true;
            }
        }
        return false;
    }

    function addMember(address x) external {
        require(isMember(msg.sender));
        members.push(x);
    }
    function removeLastMember() external {
        require(isMember(msg.sender));
        members.pop();
    }
}