// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./Contracts/ERC20.sol";

contract Main {

    // Declarar variables a utilizar en este contrato
    ERC20 private _token;
    address public owner;
    address private contractAddress;

      modifier onlyOwner() {
        require(msg.sender == owner, "No eres el propietario del contrato");
        _;
    }
     
        //  Inicializar las variables
        constructor() {
        _token = new ERC20("EdisonInc", "Eddy");
        owner = msg.sender;
        contractAddress = address(this);
    }

    // Funcion para obtener el precio del token
    function priceTokens(uint256 _numTokens) public pure returns(uint256) {
        return _numTokens * 1 ether;
    }

    // Funcion para hacer la venta de un token
    function buyTokens(address _client, uint256 _amount) public payable {
        uint256 price = priceTokens(_amount);
        require(msg.value >= price, "Adquiere mas tokens");
        uint256 returnValue = msg.value - price;
        payable(msg.sender).transfer(returnValue);

        _token.transfer(_client, _amount);
    }

    // Funcion para generar nuevos tokens
    function generateTokens(uint256 _amount) public onlyOwner {
        _token.increaseTotalSupply(contractAddress, _amount);
    }

    // Funcion para obtener la direccion del smartcontract
    function getContractAddress() public view returns(address) {
        return contractAddress;
    }

        // Funcion para obtener el balance de una cuenta
    function balanceAccount(address _account) public view returns(uint256){
        return _token.balanceOf(_account);
    }

    // Devuelve el total de token en el contrato
    function getTotalSupply() public view returns(uint256){
        return _token.totalSupply();
    }
}