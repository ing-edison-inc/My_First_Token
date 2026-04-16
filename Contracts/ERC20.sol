// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0 < 0.9.0;

import "../Interfaces/IERC20.sol";
import "../Interfaces/IERC20Metadata.sol";

contract ERC20 is IERC20, IERC20Metadata {

    // Ver que cantidad de tokens tiene un address o direccion
    mapping(address => uint256) private _balances;
    // Este mapping permite guardar los registros de permisos de asignaciones de gastos de tokens
    mapping (address => mapping(address => uint256)) private _allowances;
    // Declarar variable con total de estado 
    uint256 private _totalSupply;

    string private _name; 
    string private _symbol;

    // Variable para declarar un atributo owner con la finalidad de incorporar
    // seguridad en el contrato y que solo el dueño pueda manejar funciones sensibles en el mismo
    address public owner;

    modifier onlyOwner() {
        require(msg.sender == owner, "No eres el propietario del contrato");
        _;
    }

    // Inicializa las variables de estado _name y _symbol
    constructor(string memory name_, string memory symbol_) {
        _name =name_;
        _symbol = symbol_;
        owner = msg.sender;
    }

    // Declaracion de funciones opcionales
    function name() public view override returns(string memory) {
        return _name;
    }

     function symbol() public view override returns(string memory) {
        return _symbol;
    }

     function decimals() public pure override returns(uint8) {
        return 18;
    }

    // Declaracion de funciones obligatorias
    // Override sobreescribe las funciones y sirve para llamar o heredar las funciones declaradas
    // Devuelve el total de token totales en el contrato
    function totalSupply() public view override returns(uint256) {
        return _totalSupply;
    }

    // Devuelve el total de tokens que tiene una cuenta
    function balanceOf(address _account) public view override returns(uint256) {
        return _balances[_account];
    }

    // Permite transferir una cantidad de tokens 
    function transfer(address _to, uint256 _amount) public override returns(bool) {
        address sender = msg.sender;
        _transfer(sender, _to, _amount); 
        return true;
    }

    // Permite devolver el total de tokens que le esta permitido gastar a un remitente
    function allowance(address _owner, address _spender) public view override returns(uint256) {
        return _allowances[_owner][_spender];
    }

    // Autoriza gastar una cantidad de tokens a un remitente
    function approve(address _spender, uint256 _amount) public override returns(bool) {
        address sender = msg.sender;
        _approve(sender, _spender, _amount); 
        return true;
    }

    // Permite a un tercero autorizado transferir tokens de una cuenta a otra
    function transferFrom(address _from, address _to, uint256 _amount) public override returns(bool) {
        address spender = msg.sender;
        _spendAllowance(_from, spender, _amount); 
        _transfer(_from, _to, _amount);
        return true;
    }

    // Valida que el front no contenga valores cero y obtener que balance tiene el propietario y el remitente
   function _transfer(address _from, address _to, uint256 _amount) internal {
    require(_from != address(0), "ERC20: Transfer from the zero address.");
    require(_to != address(0), "ERC20: Transfer to the zero address.");

    uint256 fromBalance = _balances[_from];
    require(fromBalance >= _amount, "ERC20: transfer amount exceeds balance");

    unchecked {
        _balances[_from] = fromBalance - _amount;
    }

    _balances[_to] += _amount;

    emit Transfer(_from, _to, _amount);
}

function _approve(address _owner, address _spender, uint256 _amount) internal {
    require(_owner != address(0), "ERC20: Approve owner the zero address.");
    require(_spender != address(0), "ERC20: Approve to the zero address.");

    _allowances[_owner][_spender] = _amount;

    emit Approval(_owner, _spender, _amount);
}

    // Validar que el remitente permitido pueda hacer solo las operaciones autorizadas
    function _spendAllowance(address _owner, address _spender, uint256 _amount) internal {
        uint256 currentAllowance = allowance(_owner, _spender);

        if(currentAllowance != type(uint256).max) {
        require(currentAllowance >= _amount, "ERC20: insufficient allowance.");
        _approve(_owner, _spender, currentAllowance - _amount);
    }

    }

    // FUNCIONES ADICIONALES
    function _mint(address _account, uint256 _amount) internal {
        require(_account != address(0), "ERC20: mint to the zero address.");
        _totalSupply += _amount;
        _balances[_account] += _amount;

        emit Transfer(address(0), _account, _amount);
    }

    function _burn(address _account, uint256 _amount) internal {
        require(_account != address(0), "ERC20: burn from the zero address.");
        uint256 accountBalance = _balances[_account];
        require(accountBalance >= _amount, "ERC20: burn amount exceeds balance.");
        _balances[_account] = accountBalance - _amount;
        _totalSupply -= _amount;

        emit Transfer(_account, address(0), _amount);
    }

    function increaseTotalSupply(address _account, uint256 _amount) public onlyOwner {
        _mint(_account, _amount);
    } 

}