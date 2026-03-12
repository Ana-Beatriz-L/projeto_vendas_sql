create database empresa_vendas;
use empresa_vendas;

create table clientes(
id_cliente int primary key auto_increment,
nome_cliente varchar(50) not null,
regiao varchar(50) not null
);

create table vendas(
id_venda int primary key auto_increment,
id_cliente int, 
data_venda date not null,
valor_venda decimal(10,2) not null,
foreign key (id_cliente) references clientes(id_cliente)
);

insert into clientes (nome_cliente, regiao) values ('Joao Silva', 'Sul'),
('Maria Santos', 'Sudeste'),
('Pedro Oliveira', 'Nordeste'),
('Ana Souza', 'Centro-Oeste'),
('Carlos Lima', 'Norte'),
('Fernanda Costa', 'Sudeste'),
('Roberto Alves', 'Sul');
    
insert into vendas (id_cliente, data_venda, valor_venda) values (1, '2025-01-15', 1500.00),
(1, '2025-02-20', 2300.00),
(2, '2025-01-10', 3200.00),
(2, '2025-03-05', 1800.00),
(3, '2025-01-25', 950.00),
(3, '2025-02-28', 2100.00),
(4, '2025-02-12', 4200.00),
(5, '2025-03-18', 1750.00),
(6, '2025-01-30', 2900.00),
(6, '2025-02-15', 1350.00),
(7, '2025-03-22', 3800.00),
(2, '2024-12-10', 5000.00),  
(3, '2024-11-05', 1100.00);
   
create view Vendas_Mensais_por_Regiao as 
select c.regiao,
year (v.data_venda) as ano,
month (v.data_venda) as mes,
sum(v.valor_venda) as total_vendido,
avg(v.valor_venda) as ticket_medio,
count(v.id_venda) as total_pedidos
from
clientes c 
join vendas v 
on c.id_cliente = v.id_cliente
where year (v.data_venda) = 2025
group by c.regiao,
year (v.data_venda),
month (v.data_venda)
order by c.regiao, ano, mes;     

select * from Vendas_Mensais_por_Regiao; 
