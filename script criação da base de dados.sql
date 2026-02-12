create database esquema_oficina;
use esquema_oficina;

-- clientes
create table cliente (
 id_cliente int primary key auto_increment,  
 nome_cliente varchar(100) not null,  
 endereço varchar(100) not null,  
 tipo_cliente enum('pessoa física', 'pessoa juridica') not null,
 contato char(20)
); 
alter table cliente auto_increment = 1;

-- cliente pf
create table cliente_PF( 
 id_cliente int not null,  
 cpf char(20) not null unique,
 constraint fk_cliente_pf foreign key (id_cliente) references cliente(id_cliente)
); 

-- cliente pj
create table cliente_PJ( 
 id_cliente int not null,  
 cnpj char(20) not null unique,
 constraint fk_cliente_pj foreign key (id_cliente) references cliente(id_cliente)
); 

-- serviços
create table servicos( 
 id_servico int primary key auto_increment,  
 descriçao_servico varchar(100) not null,  
 preço_mao_de_obra float default 0  
); 
alter table servicos auto_increment = 1;

-- peças e produtos de estoque
create table pecas_produtos_estoque ( 
 id_ppe int primary key auto_increment,  
 descriçao_ppe varchar(100) not null,  
 quantidade_estoque int default 0,  
 preço float default 0  
); 
alter table pecas_produtos_estoque auto_increment = 1;

-- veiculos
create table veiculo( 
 placa_veiculo char(8) primary key not null,  
 marca varchar(20) not null,  
 modelo varchar(20) not null,  
 cor varchar(20) not null,  
 proprietário int not null  
);

-- ordem de serviços
create table ordem_servico( 
 id_os int auto_increment,  
 id_cliente_os int,  
 id_servico_os int,  
 id_produto_os int,  
 placa_veiculo_os char(8) not null,
 primary key (id_os, id_cliente_os),
 constraint fk_cliente foreign key (id_cliente_os) references cliente(id_cliente),
 constraint fk_servicos foreign key (id_servico_os) references servicos(id_servico),
 constraint fk_produto foreign key (id_produto_os) references pecas_produtos_estoque(id_ppe)
); 
alter table ordem_servico auto_increment = 1;

-- pagamento
create table pagamento( 
 id_pagamento int primary key auto_increment,
 id_os_pagamento int not null,
 valor_total float not null,  
 forma_pagamento enum('credito', 'debito', 'pix', 'boleto', 'dinheiro') default 'credito'
); 
alter table pagamento auto_increment = 1;
