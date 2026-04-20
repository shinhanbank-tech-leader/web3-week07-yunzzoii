// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

contract Contract {
	enum Choices { Yes, No }
	
	struct Vote {
		Choices choice;
		address voter;
	}
	
	// TODO: create a public state variable: an array of votes
	Vote[] public votes;

	Vote none = Vote(Choices(0), address(0));

	function createVote(Choices choice) external {
		// TODO: add a new vote to the array of votes state variable
		require(!hasVoted(msg.sender));
		votes.push(Vote(choice, msg.sender));
	}
	function findVote(address x) internal view returns (Vote storage) {
		for (uint i = 0; i < votes.length; i++){
			if (votes[i].voter == x) {
				return votes[i];
			}
		}
		return none;
	}
	function hasVoted(address x) public view returns (bool) {
		return findVote(x).voter == x;
	}
	function findChoice(address x) external view returns(Choices) {
		return findVote(x).choice;
	}
	function changeVote(Choices choice) external {
		require(hasVoted(msg.sender));
		Vote storage vote = findVote(msg.sender);
		vote.choice = choice;

	}
}