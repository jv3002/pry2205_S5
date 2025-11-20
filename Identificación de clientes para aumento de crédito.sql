-------------------------------------------------------------------------------
-- CASO 2: Identificación de clientes para aumento de crédito
-- Objetivo:
-- Listar clientes cuyo cupo disponible es mayor o igual al máximo cupo del
-- año anterior, calculado mediante subconsulta. Insertar el resultado en la 
-- tabla CLIENTES_CUPOS_COMPRA.
-------------------------------------------------------------------------------

INSERT INTO CLIENTES_CUPOS_COMPRA (rut_cliente, edad_cliente, cupo_disponible)
SELECT
    ---------------------------------------------------------------------------
    -- Formato de RUT: número + guion + dígito verificador
    ---------------------------------------------------------------------------
    c.numrun || '-' || c.dvrun AS rut_cliente,

    ---------------------------------------------------------------------------
    -- Cálculo de edad basado en el año actual menos año de nacimiento
    ---------------------------------------------------------------------------
    (EXTRACT(YEAR FROM SYSDATE) - EXTRACT(YEAR FROM c.fecha_nacimiento)) 
        AS edad_cliente,

    ---------------------------------------------------------------------------
    -- Cupo disponible para compras solicitado por el requerimiento
    ---------------------------------------------------------------------------
    t.cupo_disp_compra AS cupo_disponible

FROM
    cliente c
    ---------------------------------------------------------------------------
    -- Relación directa cliente → tarjeta_cliente según modelo de la BBDD
    ---------------------------------------------------------------------------
    JOIN tarjeta_cliente t 
        ON c.numrun = t.numrun

WHERE
    ---------------------------------------------------------------------------
    -- Comparación con el máximo cupo del año anterior (subconsulta)
    ---------------------------------------------------------------------------
    t.cupo_disp_compra >= (
        SELECT MAX(t2.cupo_disp_compra)
        FROM tarjeta_cliente t2
        WHERE EXTRACT(YEAR FROM t2.fecha_solic_tarjeta)
              = EXTRACT(YEAR FROM SYSDATE) - 1
    )

ORDER BY
    edad_cliente ASC;   -- Orden solicitado por el requerimiento
