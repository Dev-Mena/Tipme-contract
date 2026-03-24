//SPDX-License-Identifier: MIT
pragma  solidity ^0.8.0; 

contract tipJar{

    address public Owner;
    uint public tipAmount;

    event tipSent(address sender, uint amount, string message);
    event Withdraw(uint amount, string message);

    constructor() {
        Owner = msg.sender;
    }
        receive() external payable{
            tipAmount += msg.value;
            emit tipSent(msg.sender, msg.value, ""); 
        }

        function withdraw() public {
            require(Owner == msg.sender, "Not owner");
             uint amount = tipAmount;
             tipAmount = 0;
             (bool success, ) = Owner.call{value: amount}("");
             require(success, "withdraw failed");
             emit Withdraw(amount, "");
        }
    
}