--QUERIES UTILIZADAS


-- Receita por produto

SELECT 

`Model Name`,
SUM(`Selling Price`) AS Valor,
AVG(`Selling Price`) AS TicketMedio
FROM `project-a712f0f2-ae66-486f-967.fitnessdash.db_fitness` 
GROUP BY `Model Name`

-- Top 10 bem avaliados

SELECT `Brand Name`, `Model Name`, `Rating _Out of 5_` 
FROM `project-a712f0f2-ae66-486f-967.fitnessdash.db_fitness` 
ORDER BY `Rating _Out of 5_`DESC
LIMIT 10

-- Avaliação por Marca

SELECT 
`Brand Name`,
ROUND(AVG(`Rating _Out of 5_`), 2) AS media_avaliacao,
FROM `project-a712f0f2-ae66-486f-967.fitnessdash.db_fitness` 
GROUP BY `Brand Name`
ORDER BY media_avaliacao DESC


-- Top 3 produtos por Marca

WITH ranking_produtos AS (
    SELECT
        `Brand Name`,
        `Model Name`,
        `Selling Price`,
        ROW_NUMBER() OVER (
            PARTITION BY `Brand Name`
            ORDER BY `Selling Price` DESC
        ) AS posicao
    FROM `project-a712f0f2-ae66-486f-967.fitnessdash.db_fitness` 
)

SELECT *
FROM ranking_produtos
WHERE posicao <= 3;

-- 10 Mais Vendidos

SELECT
    `Brand Name`,
    `Model Name`, 
    COUNT(*) AS quantidade_vendida
FROM `project-a712f0f2-ae66-486f-967.fitnessdash.db_fitness` 
GROUP BY
    `Brand Name`,
    `Model Name`
ORDER BY quantidade_vendida DESC
LIMIT 10;

-- Vendas versus Faturamento

SELECT
    `Brand Name`,
    `Model Name`, 
    COUNT(*) AS quantidade_vendida,
    SUM(`Selling Price`) AS faturamento
FROM `project-a712f0f2-ae66-486f-967.fitnessdash.db_fitness` 
GROUP BY
    `Brand Name`,
    `Model Name`
ORDER BY quantidade_vendida DESC
LIMIT 10;

-- Categorização de Produtos

SELECT
    `Model Name`,
    `Selling Price`,

    CASE
        WHEN `Selling Price` >= 30000 THEN 'Premium'
        WHEN `Selling Price` >= 10000 THEN 'Intermediário'
        ELSE 'Entrada'
    END AS categoria_preco

FROM `project-a712f0f2-ae66-486f-967.fitnessdash.db_fitness`
