# My First Token

Proyecto de contratos inteligentes en Solidity centrado en la construccion y comprension de un flujo personalizado de venta de tokens ERC-20 sobre Ethereum.

Este repositorio incluye un contrato principal que despliega y administra un token llamado `EdisonInc` (`Eddy`), junto con una implementacion manual de ERC-20 con fines educativos. Tambien contiene un contrato alternativo basado en OpenZeppelin como referencia mas avanzada.

## Descripcion General

El nucleo del proyecto es [`Main.sol`](</e:/as/Escritorio E/Codecrypto academy/Ethereum/My_First_Token/Main.sol>), que:

- Despliega una instancia de token ERC-20 durante la construccion del contrato.
- Asigna la propiedad del contrato a la cuenta desplegadora.
- Calcula el precio de los tokens con una regla fija.
- Vende tokens a cambio de Ether.
- Permite al propietario emitir suministro adicional dentro del contrato.
- Expone funciones auxiliares para consultar balances, suministro total y direccion del contrato.

La logica ERC-20 utilizada por `Main.sol` se implementa en [`Contracts/ERC20.sol`](</e:/as/Escritorio E/Codecrypto academy/Ethereum/My_First_Token/Contracts/ERC20.sol>), mientras que [`MyFirstToken.sol`](</e:/as/Escritorio E/Codecrypto academy/Ethereum/My_First_Token/MyFirstToken.sol>) ofrece una variante separada basada en OpenZeppelin con funcionalidades extendidas.

## Estructura del Proyecto

```text
.
|-- Main.sol
|-- MyFirstToken.sol
|-- Contracts/
|   `-- ERC20.sol
`-- Interfaces/
    |-- IERC20.sol
    `-- IERC20Metadata.sol
```

## Componentes Principales

### `Main.sol`

Contrato principal encargado de la logica de venta del token.

Funciones clave:

- `priceTokens(uint256 _numTokens)`: devuelve el costo de compra usando la regla `1 token = 1 ether`.
- `buyTokens(address _client, uint256 _amount)`: transfiere tokens a un comprador y reembolsa cualquier exceso de Ether enviado.
- `generateTokens(uint256 _amount)`: emite nuevos tokens hacia la direccion del contrato. Restringida al propietario.
- `balanceAccount(address _account)`: devuelve el balance de tokens de una direccion.
- `getTotalSupply()`: devuelve el suministro total del token.
- `getContractAddress()`: devuelve la direccion del contrato `Main` desplegado.

### `Contracts/ERC20.sol`

Implementacion personalizada de ERC-20 que incluye:

- `transfer`
- `approve`
- `transferFrom`
- `allowance`
- `balanceOf`
- `totalSupply`
- `increaseTotalSupply`

Notas tecnicas:

- Usa `18` decimales.
- Protege la emision con el modificador `onlyOwner`.
- Emite nuevos tokens mediante `increaseTotalSupply(address _account, uint256 _amount)`.

### `MyFirstToken.sol`

Implementacion alternativa basada en contratos de OpenZeppelin.

Extensiones incluidas:

- `ERC20`
- `ERC20Burnable`
- `ERC20Pausable`
- `ERC20Permit`
- `ERC20FlashMint`
- `ERC1363`
- `Ownable`

Este contrato resulta util como referencia para comparar una implementacion artesanal con un enfoque mas cercano a estandares de produccion.

## Logica de Venta del Token

El modelo de precios del token es fijo:

```solidity
1 token = 1 ether
```

Eso significa que:

- Comprar `1` token requiere enviar `1 ether`.
- Comprar `2` tokens requiere enviar `2 ether`.
- Si se envia mas Ether del necesario, `buyTokens` devuelve el excedente.

Ejemplo:

```solidity
priceTokens(2) // retorna 2 ether
```

## Flujo de Uso

1. Se despliega `Main.sol`.
2. El constructor crea el token `EdisonInc (Eddy)`.
3. El propietario emite inventario para el contrato usando `generateTokens`.
4. Los compradores adquieren tokens mediante `buyTokens` enviando Ether.
5. Los balances y el suministro pueden consultarse con las funciones `view` publicas.

## Despliegue en Remix

### 1. Abrir Remix

Accede a [Remix IDE](https://remix.ethereum.org/) y crea un nuevo workspace o carga los archivos del proyecto.

### 2. Importar los archivos del proyecto

Asegurate de que los siguientes archivos y carpetas esten presentes en Remix:

- `Main.sol`
- `Contracts/ERC20.sol`
- `Interfaces/IERC20.sol`
- `Interfaces/IERC20Metadata.sol`

Si tambien quieres revisar el contrato basado en OpenZeppelin, agrega:

- `MyFirstToken.sol`

### 3. Seleccionar el compilador de Solidity

Abre la pestaña `Solidity Compiler` y utiliza una version de compilador compatible con:

- `Main.sol`: `^0.8.20`
- `Contracts/ERC20.sol`: `>=0.8.0 <0.9.0`

La version `0.8.20` es una opcion segura para el flujo principal de este proyecto.

### 4. Compilar los contratos

Compila `Main.sol`. Remix tambien deberia resolver y compilar automaticamente los archivos importados dentro de `Contracts/` e `Interfaces/`.

### 5. Abrir el panel de despliegue

Ve a la pestaña `Deploy & Run Transactions`.

Elige el entorno que quieras utilizar:

- `Remix VM` para pruebas locales.
- `Injected Provider` si quieres usar MetaMask en una red de prueba.

### 6. Desplegar `Main.sol`

Selecciona `Main` en el menu desplegable de contratos y haz clic en `Deploy`.

El constructor no requiere parametros.

### 7. Emitir tokens al contrato

Despues del despliegue, ejecuta:

```solidity
generateTokens(100)
```

Esta accion crea `100` tokens y los asigna a la direccion del contrato para que posteriormente puedan venderse.

Importante:

- Solo la cuenta desplegadora puede ejecutar `generateTokens`.

### 8. Verificar el suministro disponible

Utiliza:

```solidity
getTotalSupply()
```

Tambien puedes inspeccionar el balance que mantiene el contrato con:

```solidity
balanceAccount(<direccion_del_contrato>)
```

La direccion del contrato puede obtenerse llamando a:

```solidity
getContractAddress()
```

### 9. Comprar tokens

Para comprar tokens, ejecuta:

```solidity
buyTokens(<direccion_del_comprador>, <cantidad>)
```

Antes de enviar la transaccion en Remix:

- Ajusta el campo `Value` con la cantidad de Ether requerida.
- Ejemplo: para comprar `2` tokens, envia `2 ether`.

Ejemplo de llamada:

```solidity
buyTokens(0xBuyerAddress, 2)
```

Con este valor de transaccion:

```text
2 ether
```

### 10. Verificar el balance del comprador

Despues de la compra, consulta el balance del comprador:

```solidity
balanceAccount(0xBuyerAddress)
```

## Notas y Limitaciones

- El precio del token es fijo y no es configurable.
- El contrato actualmente no expone una funcion para retirar el Ether recaudado.
- `Main.sol` y `MyFirstToken.sol` representan dos enfoques distintos y no estan conectados entre si.
- Este repositorio es adecuado para aprendizaje y experimentacion, pero todavia no esta preparado para un despliegue en produccion.

## Mejoras Sugeridas

- Agregar una funcion para retirar el Ether acumulado por la venta de tokens.
- Emitir eventos especificos para compras de tokens y operaciones de emision.
- Hacer configurable el precio del token.
- Agregar pruebas unitarias automatizadas.
- Consolidar el repositorio alrededor de una unica implementacion lista para produccion.

## Licencia

Este proyecto utiliza la licencia `MIT`, tal como se declara en los archivos fuente.

## Desarrollado por

- Ing. EDISON SALINAS CAMACHO 
- Mail: ing.edison.inc@gmail.com

## Haz un pull request dando tu aporte o enviame un correo, aprendemos y mejoramos mas.
