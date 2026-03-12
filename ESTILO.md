# Guia de Estilo do Projeto Vendas SQL

Para garantir a legibilidade, consistência e facilitar a integração com ferramentas de BI, os seguintes padrões de nomenclatura foram adotados:

## Tabelas
*   **Formato:** Nome no plural, em letras minúsculas, com palavras separadas por underscore (`_`).
*   **Exemplos:** `clientes`, `produtos`, `vendas_itens`.
*   **Justificativa:** O plural indica que a tabela armazena uma coleção de entidades. O underscore (snake_case) é o padrão mais compatível com bancos de dados SQL e evita problemas com case-sensitivity.

## Colunas
*   **Formato:** Nome descritivo em letras minúsculas, com palavras separadas por underscore (`_`). O nome da tabela é utilizado como prefixo para chaves primárias e estrangeiras para facilitar a identificação.
*   **Exemplos:**
    *   `id_cliente` (Chave Primária da tabela `clientes`)
    *   `id_produto` (Chave Estrangeira referenciando `produtos`)
    *   `nome_cliente`, `email_cliente`
    *   `data_cadastro_cliente`
*   **Justificativa:** O prefixo da tabela nas colunas (especialmente em chaves) torna as queries com `JOIN` muito mais legíveis, pois você sabe exatamente de qual tabela a coluna vem sem precisar usar apelidos (`AS`) o tempo todo.

## Datas
*   **Formato:** No banco de dados, utilizar o tipo `DATE` inerentemente. Para filtros e condições no código SQL, utilizaremos o formato `'YYYY-MM-DD'` (ISO 8601).
*   **Exemplo:** `WHERE data_venda >= '2026-01-01'`
*   **Justificativa:** O formato `YYYY-MM-DD` é o único formato de data não ambíguo, aceito por todos os bancos de dados SQL. Ele também ordena corretamente quando tratado como string, garantindo consistência em relatórios e exports.
