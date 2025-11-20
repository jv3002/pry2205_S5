-------------------------------------------------------------------------------
-- CASO 1: Listado de Clientes Trabajadores Dependientes
-- Objetivo:
-- Identificar clientes con profesión Contador o Vendedor cuyo año de inscripción
-- sea mayor al promedio redondeado de los años de inscripción en la tabla.
-------------------------------------------------------------------------------

SELECT
    ---------------------------------------------------------------------------
    -- RUT con guión
    ---------------------------------------------------------------------------
    c.numrun || '-' || c.dvrun                                   AS "RUT CLIENTE",

    ---------------------------------------------------------------------------
    -- Nombre formateado tipo 'Nombre Apellido' con INITCAP y manejo de nulos
    ---------------------------------------------------------------------------
    INITCAP(c.pnombre || ' ' || NVL(c.snombre,''))               AS "NOMBRE",

    ---------------------------------------------------------------------------
    -- Apellidos en formato capitalizado
    ---------------------------------------------------------------------------
    INITCAP(c.appaterno || ' ' || NVL(c.apmaterno,''))           AS "APELLIDO",

    ---------------------------------------------------------------------------
    -- Profesión en mayúsculas según ejemplo de formato
    ---------------------------------------------------------------------------
    UPPER(po.nombre_prof_ofic)                                   AS "PROFESION",

    ---------------------------------------------------------------------------
    -- Año de inscripción extraído de la fecha
    ---------------------------------------------------------------------------
    EXTRACT(YEAR FROM c.fecha_inscripcion)                       AS "AÑO INSCRIPCION"

FROM
    cliente c
    JOIN profesion_oficio po
        ON c.cod_prof_ofic = po.cod_prof_ofic
    JOIN tipo_cliente tc
        ON c.cod_tipo_cliente = tc.cod_tipo_cliente

WHERE
    ---------------------------------------------------------------------------
    -- Filtros por profesión (contador o vendedor)
    ---------------------------------------------------------------------------
    LOWER(po.nombre_prof_ofic) IN ('contador', 'vendedor')

    ---------------------------------------------------------------------------
    -- Solo trabajadores dependientes
    ---------------------------------------------------------------------------
    AND LOWER(tc.nombre_tipo_cliente) = 'trabajadores dependientes'

    ---------------------------------------------------------------------------
    -- Año de inscripción mayor al promedio redondeado
    ---------------------------------------------------------------------------
    AND EXTRACT(YEAR FROM c.fecha_inscripcion) >
        ( SELECT ROUND(AVG(EXTRACT(YEAR FROM fecha_inscripcion)))
          FROM cliente )

ORDER BY
    c.numrun ASC;   -- Orden esperado según requerimiento

