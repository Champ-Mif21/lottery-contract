// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Lottery {
    address public manager;
    address[] public players;

    constructor(){
manager = msg.sender;
    }


    function enter () public payable {
        require(msg.value > .01 ether, "Minimum ether to be send is .01 ETH" );
players.push(msg.sender);
    }

   function getPlaters() public view returns(address[] memory) {
return players;
   }

    function random() private view returns (uint) {
        return uint(keccak256(abi.encodePacked(block.difficulty, block.timestamp,players)));

    }

function pickWinner () public restricted {
// require(msg.sender == manager, "Only manager can pick winner!");

    uint index = random() % players.length;
    address winner = players[index];
   payable(winner).transfer(address(this).balance);
players= new address[](0);
//    delete players ;
} 



modifier restricted() {
require(msg.sender == manager, "Only manager can call this!");
_;
}

}
