# Limpeza dos dados

Cada mês o ERP exporta um ficheiro `encomendas_AAAA-MM.csv` com os mesmos problemas. Toda a limpeza é feita no Power Query, na leitura: os ficheiros de origem não são alterados, e um mês novo só precisa de ser posto na pasta e de um Refresh.

## Ficheiros de encomendas

| Problema na exportação | Tratamento | Consulta |
|---|---|---|
| Vários ficheiros, um por mês, na mesma pasta que outros ficheiros | São lidos todos os `encomendas_*.csv` da pasta; o resto é ignorado (ex.: `encomendas_rascunho.xlsx`) | Encomendas |
| Codificação Windows-1252 (acentos estragados se lida como UTF-8) | Leitura com codificação 1252 | Transform Sample File |
| Linhas de título antes do cabeçalho | Removidas | Transform Sample File |
| Linhas vazias | Removidas | Transform Sample File |
| Linha TOTAL no fim, que soma tudo (incluindo duplicados e canceladas) | Removida: só ficam linhas cujo número de encomenda começa por "ENC-" | Transform Sample File |
| Datas em dois formatos | Convertidas com regional pt-PT | Encomendas |
| Valor com "€" e separador de milhares "." | "€" retirado; conversão com regional de-DE ("." milhares, "," decimal) | Encomendas |
| Quantidade com "un" | "un" retirado; número inteiro | Encomendas |
| Clientes e estados com maiúsculas e espaços inconsistentes | Primeira letra maiúscula e espaços retirados; exceção corrigida à mão ("Sonae MC") | Encomendas |
| Encomendas duplicadas | Removidas pelo número da encomenda | Encomendas |
| Códigos de produto em minúsculas | Passados a maiúsculas antes do cruzamento com os produtos (sem isto, parte das encomendas ficava sem categoria) | Encomendas |
| Mês não existe como coluna | Criado a partir do nome do ficheiro | Encomendas |

## Tabelas de referência

| Problema | Tratamento | Consulta |
|---|---|---|
| `produtos.xlsx`: título no topo | Removido | Produtos |
| `produtos.xlsx`: categoria só na primeira linha de cada grupo | Preenchida para baixo | Produtos |
| `transportadoras.csv`: Windows-1252, vírgula decimal na tarifa | Codificação 1252; tarifa convertida com regional de-DE | transportadoras / Encomendas |

## Decisões

- **Encomendas canceladas não têm custo de transporte.** Entregues e em trânsito têm.
- **Transportadora sem tarifa.** Em abril aparece a TRP05, que não existe no ficheiro de transportadoras. As encomendas ficam no relatório (contam para entregas e atrasos), mas sem custo, e o cartão "Encomendas sem tarifa" assinala-as. Excluí-las escondia o problema; atribuir-lhes uma tarifa inventava um custo.
- **Colunas calculadas na leitura:** dias de atraso e atrasada (só nas entregues), classe de atraso, faixa de valor, peso total (quantidade × peso unitário) e custo de transporte (peso total × tarifa).
