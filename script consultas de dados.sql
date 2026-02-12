-- Liste todos os clientes cadastrados.
select * from cliente;

-- 	Liste os clientes do tipo pessoa física.
select * from cliente where tipo_cliente = 'pessoa fisica';

-- Liste os serviços com preço de mão de obra maior que 100.
select * from servicos where preço_mao_de_obra > 100;

-- Liste as OS do veículo de placa ABC1A23.
select * from ordem_servico where placa_veiculo_os = 'ABC1A23';

-- Liste os serviços mostrando um novo campo chamado preço_com_taxa, acrescentando 10% ao valor da mão de obra.
select 
id_servico, descriçao_servico, preço_mao_de_obra, 
((preço_mao_de_obra * 0.1) + preço_mao_de_obra) as preço_com_taxa
from servicos;

-- Liste os pagamentos mostrando um campo valor_com_desconto, dando 5% de desconto.
select
id_pagamento, forma_pagamento, valor_total, (valor_total - (valor_total * 0.05)) as valor_com_desconto
from pagamento;

-- Liste as peças mostrando um campo chamado estoque_status:
select 
descriçao_ppe, quantidade_estoque, preço,
case
	when quantidade_estoque < 20 then 'baixo'
    else 'ok'
	end as estoque_status
from pecas_produtos_estoque;

-- Liste os clientes em ordem alfabética.
select * from cliente order by nome_cliente;

-- Liste os produtos do mais caro para o mais barato.
select * from pecas_produtos_estoque order by preço desc;

-- Liste as OS mostrando: id_os, nome do cliente e placa do veículo.
select
os.id_os, 
c.nome_cliente,
os.placa_veiculo_os
from ordem_servico os
inner join cliente c on os.id_cliente_os = c.id_cliente;

-- Liste os clientes PF com seus CPFs.
select 
c.nome_cliente,
pf.cpf
from cliente c
inner join cliente_pf pf on pf.id_cliente = c.id_cliente;

-- Conte quantos clientes existem por tipo (PF e PJ).
select 
c.tipo_cliente,
count(*) as total_cliente
from cliente c
group by tipo_cliente;

-- Mostre as formas de pagamento cujo total recebido é maior que 500.
select 
forma_pagamento,
sum(valor_total) as total_recebido
from pagamento p
group by  forma_pagamento
having sum(valor_total) > 500;

-- Mostre os clientes e o total gasto por cada um.
select
c.id_cliente,
c.nome_cliente,
sum(p.valor_total)as valor_total_gasto
from cliente c 
join ordem_servico os on c.id_cliente = os.id_cliente_os
join pagamento p on os.id_os = p.id_os_pagamento
group by c.id_cliente, c.nome_cliente;

