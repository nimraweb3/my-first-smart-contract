// SPDX-License-Identifier: MIT
pragma solidity 0.8.19;
contract GymMembership{
     // 1. STORE MEMBER COUNT
     uint256 totalMembers;

     // 2. STRUCT - Create a Member Card
     struct Member {

        string name;
        string MemberShipType; // "Bronze", "Silver", "Gold"
        uint256 joinDate;
        uint256 monthlyFee;
         bool    isActive;

     }
     // 3. ARRAY - List of all members
     Member [] public allMembers;

     // 4. MAPPING - Find member by name instantly
     mapping (string => uint256) public nameToMemberShipFee;

     // 5. MAPPING - Check if someone is a member
     mapping (string => bool) public isMemberActive;

     // FUNCTION 1: Add a new member
     function joinGym(string memory _name, string memory _type, uint256 _fee) public {

        allMembers.push(Member( _name, _type , block.timestamp, _fee, true));
        nameToMemberShipFee[_name] = _fee;
        isMemberActive[_name] = true;
        totalMembers = totalMembers + 1;

     }

         // FUNCTION 2: Get member fee
         function getMemberShipFee(string memory _name) public view returns(uint256) {
            return nameToMemberShipFee[_name];

         }
        // FUNCTION 3: Cancel membership
        function cancelMemberShip(string memory _name) public {
            isMemberActive[_name] = false; 
        }
         // FUNCTION 4: Get total members

         function getTotalMembers() public view  returns (uint256) {
         return totalMembers;

         }


}