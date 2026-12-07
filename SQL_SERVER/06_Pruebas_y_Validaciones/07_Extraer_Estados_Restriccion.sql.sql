
USE DataShield360;
GO

SELECT
    TRIM(value) AS Estado_Permitido
FROM sys.check_constraints AS c
CROSS APPLY STRING_SPLIT(
    REPLACE(
        REPLACE(
            REPLACE(c.definition, '[estado]=', ''),
            '(', ''
        ),
        ')', ''
    ),
    'OR'
)
WHERE c.name = 'CK_Ventas_Estado';
