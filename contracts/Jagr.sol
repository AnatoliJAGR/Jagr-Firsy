// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract RandomToken is ERC20 {
    constructor() ERC20(_generateRandomName(), "RND") {
        // Выпуск 1,000,000 токенов деплоеру
        _mint(msg.sender, 1000000 * 10 ** decimals());
    }

    // Внутренняя функция для генерации названия
    function _generateRandomName() internal view returns (string memory) {
        string[5] memory adjectives = ["Super", "Golden", "Cyber", "Mega", "Fast"];
        string[5] memory nouns = ["Moon", "Rocket", "Star", "Chain", "Doge"];
        
        // Создаем псевдорандомное число на основе данных блока
        uint256 rand = uint256(keccak256(abi.encodePacked(block.timestamp, msg.sender, block.prevrandao)));
        
        uint256 adjIndex = rand % adjectives.length;
        uint256 nounIndex = (rand / 10) % nouns.length; // Используем другую часть числа

        return string(abi.encodePacked(adjectives[adjIndex], " ", nouns[nounIndex], " Token"));
    }
}
