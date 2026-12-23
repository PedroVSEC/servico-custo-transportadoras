# Que transportadora compensa: serviço e custo de 4 transportadoras

Relatório mensal de serviço e custo por transportadora, construído em Power BI a partir das exportações do ERP de uma distribuidora de componentes industriais. Atualiza-se num clique quando chega o ficheiro de um mês novo, e inclui uma página de cenários para testar a repartição dos envios. Dados simulados.

![Relatório mensal](visuais/relatorio-mensal.png)

## A pergunta

Como repartir os envios pelas transportadoras? Compensa pagar mais por pontualidade?

Hoje é difícil responder porque o ficheiro do ERP vem todos os meses com os mesmos problemas (duplicados, nomes escritos de formas diferentes, números com texto), que têm de ser corrigidos antes de se poder olhar para os números.

## O que o relatório faz

- **Lê todos os meses de uma pasta.** Cada exportação mensal (`encomendas_AAAA-MM.csv`) é limpa e junta automaticamente; para acrescentar um mês basta pôr o ficheiro na pasta e fazer Refresh. Outros ficheiros na pasta são ignorados.
- **Corrige os problemas da exportação na leitura:** linhas de título e de totais, duplicados, números com "€" e "un", datas em dois formatos, nomes de clientes escritos de várias formas, códigos de produto em minúsculas. Os ficheiros de origem não são alterados. Detalhe em [docs/limpeza.md](docs/limpeza.md).
- **Cruza as encomendas com produtos e tarifas** para calcular peso e custo de transporte por encomenda.
- **Assinala dados em falta em vez de os esconder.** Quando entrou o ficheiro de abril apareceu uma transportadora sem tarifa (TRP05); as encomendas ficam no relatório e são contadas num cartão próprio.
- **Página de cenários:** o diretor escolhe a tarifa de uma transportadora numa segmentação e vê o custo e os atrasos evitados se todos os envios passassem para ela.

![Dependências das consultas](visuais/dependencias.png)

## Principais conclusões

- **A Iberlog concentra os atrasos.** Nos 4 meses, 55,2% das entregas chegaram atrasadas. A Iberlog tem 76,2% de atrasos (+20,9 p.p. face à média): faz 40% das entregas e causa 55% dos atrasos (131 de 238).
- **Pagar mais nem sempre compra pontualidade.** A Iberlog é a mais barata (0,31 €/kg, 13,90 € por encomenda) e a que mais atrasa. A Atlântica é a mais pontual (18,6% de atrasos), mas custa o dobro por encomenda (28,36 €), e passar-lhe todo o volume custa 21,17 € por cada atraso evitado. A Rápido Norte é mais cara do que a TransMinho (0,42 contra 0,38 €/kg) com o mesmo nível de serviço (45,6% contra 46,8%). A forma mais barata de reduzir atrasos é tirar volume à Iberlog: 11,42 € por atraso evitado.
- **Passar tudo para a TransMinho poupa dinheiro, mas evita menos atrasos.** À tarifa atual poupa cerca de 78 € e evita cerca de 36 atrasos, menos do que os 50 de passar só a Iberlog: a Atlântica atrasa menos do que a TransMinho e a Rápido Norte é comparável, por isso mudá-las não ajuda. Pressupõe que a TransMinho mantém a qualidade com o aumento de volume.

## Recomendação

**Transferir gradualmente o volume da Iberlog para a TransMinho.** Se for total, evita cerca de 50 atrasos por um custo adicional de 578 € (11,42 € por atraso evitado). Acompanhar a % de atraso da TransMinho todos os meses e travar a transferência se passar os 60% dois meses seguidos: acima disso, cada atraso evitado custa mais do que com a Atlântica.

**Opção de custo: passar também a Atlântica e a Rápido Norte para a TransMinho.** Poupa cerca de 656 € face à recomendação anterior, com cerca de 14 atrasos a mais. Se a TransMinho pedir uma subida de tarifa pelo aumento de volume, o teto é 0,42 €/kg (hoje 0,38): acima disso, o custo por atraso evitado passa os 21,17 € da Atlântica.

Os números vêm de apenas 4 meses de dados.

![Cenários](visuais/cenarios.png)

## Limitações

- Dados simulados, gerados com IA para reproduzir problemas típicos de uma exportação de ERP.
- Só 4 meses de dados: uma amostra pequena, em que variações de mês para mês podem ser apenas ruído.
- O cenário assume que a TransMinho mantém os 46,8% de atrasos com cerca de 5,5× as entregas atuais.
- A leitura do CSV assume 10 colunas: se o ERP acrescentar uma, os dados desalinham sem dar erro.
- O custo é calculado só como peso × tarifa por kg, sem outros custos como valores mínimos por envio ou portagens.

## Como usar

1. Descarregar a pasta `dados/` e o ficheiro `dashboard/relatorio-transportadoras.pbix`.
2. No Power BI Desktop: **Transform data**, mudar o parâmetro `PastaDados` para o caminho da pasta `dados/` (terminado em `\`), **Close & Apply** e **Refresh**.
3. Para testar um mês novo, acrescentar um ficheiro `encomendas_AAAA-MM.csv` com o mesmo formato e fazer Refresh.

O código M das consultas está em [power-query/](power-query/), para leitura sem abrir o Power BI.

## Ferramentas

Power BI: Power Query (leitura de pasta, limpeza, junções, parâmetro de caminho), modelo de dados, DAX (incluindo CALCULATE/REMOVEFILTERS e um parâmetro What-if), 2 páginas.

## Dados

Simulados, criados para reproduzir os problemas típicos de uma exportação de ERP. A empresa (Nortex Componentes), os clientes e as transportadoras são fictícios. `stock_mensal.xlsx` é usado por duas consultas de stock que não entram no relatório.
