// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0 < 0.9.0;

import "./IERC20.sol";

interface IERC20Metadata is IERC20 {

// Declaracion de funciones opcionales
// Funcion para definir el nombre del token o de la moneda digital
function name() external view returns (string memory);
// Funcion para leer o reconocer el simbolo del token o de la moneda digital
function symbol() external view returns (string memory);
// Funcion para determinar o consultar la cantidad de decimales del token
function decimals() external view returns (uint8);

}

