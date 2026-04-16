// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0 < 0.9.0;

interface IERC20 {

    // Declaracion de eventos
    // Se utiliza para reportar transferencias (desde donde a donde y cuando)
    event Transfer(address indexed _from, address indexed _to, uint256 _value);
    // Permite reportar aprobaciones de gastos o transferencias de tokens
    event Approval(address indexed _owner, address indexed _spender, uint256 _value);

    // Declaracion de funciones obligatorias
    // Devuelve el total de token que hay en el smartcontract
    function totalSupply() external view returns (uint256);
    //  Devuelve el saldo del token a un usuario
    function balanceOf(address _owner) external view returns (uint256);
    // Tranfiere un numero de tokens desde el remitente a otra direccion
    function transfer(address _to, uint256 _value) external returns (bool);
    // Permite habilitar a un tercero transferir token a una direccion o cuenta - desde donde a donde y cuanto
    function transferFrom(address _from, address _to, uint256 _value) external returns (bool);
    // Habilita a un tervero a gastar tokens a nombre del propietario owner
    function approve(address _spender, uint256 _value) external returns (bool);
    // Permite devolver la cantidad de tokens que esta permitido gastar (cuanto se permite gastar)
    function allowance(address _owner, address _spender) external view returns (uint256);


    
}