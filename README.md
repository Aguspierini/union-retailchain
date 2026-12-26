# union-retailchain
Comparación de resultados

El operador UNION combina los registros de ambas sucursales eliminando las filas completamente duplicadas, mientras que UNION ALL combina todos los registros sin eliminar ninguno.

Por este motivo, la cantidad de filas obtenidas con UNION ALL será mayor o igual a la obtenida con UNION.

Para elaborar un catálogo unificado, resulta conveniente utilizar UNION, mientras que para realizar una auditoría de stock es preferible utilizar UNION ALL, ya que permite conservar todos los registros.

1. ¿Cuántas filas devuelve cada consulta y por qué?
Ambas consultas devuelven la misma cantidad de filas:
UNION	14
UNION ALL	14
Si bien existen productos que se repiten en ambas sucursales, no se eliminó ninguna fila con UNION, ya que las cantidades de stock son diferentes.

Por ejemplo:
Producto	Stock Norte	Stock Sur
"Monitor 4K 27"""	5	3
Teclado Mecánico	20	18
SSD Externo 1TB	10	7
Webcam HD 1080p	12	9
El operador UNION compara todas las columnas seleccionadas. Como el stock es diferente, las filas no son completamente idénticas y se mantienen en el resultado.

2. ¿Por qué UNION ALL es más eficiente que UNION?
UNION ALL es generalmente más eficiente porque combina todos los registros sin realizar una verificación de duplicados.
En cambio, UNION realiza una operación adicional de eliminación de duplicados (DISTINCT), que puede implicar ordenar los registros o utilizar estructuras de hashing para identificar filas idénticas.
Esto requiere mayor consumo de memoria, procesamiento y, en algunos casos, espacio temporal en disco.

3. ¿En qué casos de negocio usarías cada uno?
Casos de uso de UNION:
- Base de datos de clientes: unificar los clientes de dos empresas que se fusionaron, evitando registros duplicados.
- Campañas de marketing: generar un listado único de correos electrónicos provenientes de diferentes campañas publicitarias.
Casos de uso de UNION ALL:
- Auditoría financiera: consolidar movimientos bancarios de distintas cuentas, conservando todas las transacciones.
- Reporte de ventas: integrar las ventas de diferentes canales comerciales sin perder operaciones que puedan tener los mismos valores.

4. ¿Qué pasa si las columnas no coinciden en número o tipo?
Para utilizar UNION y UNION ALL, ambas consultas deben cumplir las siguientes condiciones:
- Tener la misma cantidad de columnas.
- Tener tipos de datos compatibles en las columnas correspondientes.
- Respetar el orden de las columnas según el significado de los datos.

Si no coincide la cantidad de columnas
SQL Server genera el siguiente error:
Msg 205
All queries combined using a UNION, INTERSECT or EXCEPT
operator must have an equal number of expressions
in their target lists.
Esto significa que ambas consultas deben tener la misma cantidad de columnas.
Si no coinciden los tipos de datos
SQL Server intentará convertir automáticamente los tipos de datos. Si la conversión no es posible, generará un error.
