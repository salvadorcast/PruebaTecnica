
/* 
A) Cuentas vencidas Asumiendo que existe fecha_limite en cuentas. 

 Muestra clientes con saldo pendiente y cuya fecha límite ya venció y se calcula los días de atraso.
 */
SELECT c.id_cliente,
    CONCAT(c.nombre, ' ', c.apellido) AS cliente,
    cu.saldo AS saldo_pendiente,
    CURRENT_DATE - cu.fecha_limite AS dias_atraso
FROM clientes c
    INNER JOIN cuentas cu ON c.id_cliente = cu.id_cliente
WHERE cu.saldo > 0
    AND cu.fecha_limite < CURRENT_DATE
ORDER BY dias_atraso DESC; 

/* 
B) Top 5 clientes por volumen transaccionado en los últimos 30 días 

Esta consulta suma todo el dinero movido por cada cliente.

 Obtiene los 5 clientes que más dinero han movido durante los últimos 30 días.
 */
SELECT c.id_cliente,
    CONCAT(c.nombre, ' ', c.apellido) AS cliente,
    SUM(t.monto) AS volumen_transaccionado
FROM clientes c
    INNER JOIN cuentas cu ON c.id_cliente = cu.id_cliente
    INNER JOIN transacciones t ON cu.id_cuenta = t.id_cuenta
WHERE t.fecha_transaccion >= CURRENT_DATE - INTERVAL '30 days'
GROUP BY c.id_cliente,
    c.nombre,
    c.apellido
ORDER BY volumen_transaccionado DESC
LIMIT 5; 

/*

C) Posibles transacciones duplicadas 
 Condiciones aplicadas:

 - Mismo cliente.
 - Mismo monto.
 - Menos de 5 minutos de diferencia.

 */
SELECT c.id_cliente,
    CONCAT(c.nombre, ' ', c.apellido) AS cliente,
    t1.id_transaccion AS transaccion_1,
    t2.id_transaccion AS transaccion_2,
    t1.monto,
    t1.fecha_transaccion AS fecha_1,
    t2.fecha_transaccion AS fecha_2,
    ABS(
        EXTRACT(
            EPOCH
            FROM (
                    t2.fecha_transaccion - t1.fecha_transaccion
                )
        )
    ) / 60 AS diferencia_minutos
FROM transacciones t1
    INNER JOIN transacciones t2 ON t1.id_transaccion < t2.id_transaccion
    AND t1.monto = t2.monto
    INNER JOIN cuentas cu1 ON t1.id_cuenta = cu1.id_cuenta
    INNER JOIN cuentas cu2 ON t2.id_cuenta = cu2.id_cuenta
    INNER JOIN clientes c ON cu1.id_cliente = c.id_cliente
    AND cu2.id_cliente = c.id_cliente
WHERE ABS(
        EXTRACT(
            EPOCH
            FROM (
                    t2.fecha_transaccion - t1.fecha_transaccion
                )
        )
    ) < 300
ORDER BY c.id_cliente,
    t1.fecha_transaccion;

