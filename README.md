# union-retailchain
Comparación de resultados

El operador UNION combina los registros de ambas sucursales eliminando las filas completamente duplicadas, mientras que UNION ALL combina todos los registros sin eliminar ninguno.

Por este motivo, la cantidad de filas obtenidas con UNION ALL será mayor o igual a la obtenida con UNION.

Para elaborar un catálogo unificado, resulta conveniente utilizar UNION, mientras que para realizar una auditoría de stock es preferible utilizar UNION ALL, ya que permite conservar todos los registros.
