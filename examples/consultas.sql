-- Exemplos com dados sintéticos: itens abaixo do estoque mínimo
SELECT unidade_ficticia, produto_ficticio, saldo, estoque_minimo
FROM estoque_sintetico
WHERE saldo < estoque_minimo
ORDER BY (estoque_minimo - saldo) DESC;

-- Cobertura estimada em meses
SELECT
  unidade_ficticia,
  produto_ficticio,
  saldo,
  consumo_medio_mensal,
  ROUND(saldo * 1.0 / NULLIF(consumo_medio_mensal, 0), 2) AS meses_de_cobertura
FROM estoque_sintetico
ORDER BY meses_de_cobertura ASC;
