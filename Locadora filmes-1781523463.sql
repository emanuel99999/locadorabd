CREATE TABLE IF NOT EXISTS `usuarios` (
	`nome_usuario` int AUTO_INCREMENT NOT NULL UNIQUE,
	`email` varchar(255) NOT NULL,
	`id_usuario` decimal(10,0) NOT NULL,
	`cpf_usuario` decimal(10,0) NOT NULL,
	`celular` varchar(255) NOT NULL,
	`cep` decimal(10,0),
	`data_nascimento` date NOT NULL
);
CREATE TABLE IF NOT EXISTS `aluguel` (
	`data_hora` datetime,
	`id_filme` int AUTO_INCREMENT NOT NULL UNIQUE,
	`valor_filme` decimal(10,0),
	`id_usuario` int NOT NULL,
	`devolucao` datetime,
	PRIMARY KEY (`id_filme`)
);
CREATE TABLE IF NOT EXISTS `filme` (
	`id_filme` int AUTO_INCREMENT NOT NULL UNIQUE,
	`genero` int NOT NULL,
	`faixa_etaria` int NOT NULL,
	`diretor` int NOT NULL,
	`ano` date,
	`premiacao` int NOT NULL,
	PRIMARY KEY (`id_filme`)
);
CREATE TABLE IF NOT EXISTS `funcionarios` (
	`nome_funcionario` int AUTO_INCREMENT NOT NULL UNIQUE,
	`cpf` decimal(10,0) NOT NULL,
	`id_funcionario` int NOT NULL,
	`email` varchar(255) NOT NULL,
	`celular_funcionario` decimal(10,0) NOT NULL
);
-- Domínio para gênero do filme
CREATE TABLE IF NOT EXISTS `generos` (
	`id` int AUTO_INCREMENT NOT NULL COMMENT 'Identificador do gênero',
	`nome` varchar(120) NOT NULL COMMENT 'Nome do gênero',
	PRIMARY KEY (`id`)
) COMMENT='Domínio para gênero do filme';
-- Domínio para classificação etária
CREATE TABLE IF NOT EXISTS `faixas_etarias` (
	`id` int AUTO_INCREMENT NOT NULL COMMENT 'Identificador da faixa etária',
	`descricao` varchar(80) NOT NULL COMMENT 'Ex.: 10+, 12+, 16+, 18+',
	PRIMARY KEY (`id`)
) COMMENT='Domínio para classificação etária';
-- Domínio para diretores
CREATE TABLE IF NOT EXISTS `diretores` (
	`id` int AUTO_INCREMENT NOT NULL COMMENT 'Identificador do diretor',
	`nome` varchar(160) NOT NULL COMMENT 'Nome do diretor',
	PRIMARY KEY (`id`)
) COMMENT='Domínio para diretores';
-- Domínio para premiações (opcional)
CREATE TABLE IF NOT EXISTS `premiacoes` (
	`id` int AUTO_INCREMENT NOT NULL COMMENT 'Identificador da premiação',
	`nome` varchar(160) NOT NULL COMMENT 'Nome da premiação',
	PRIMARY KEY (`id`)
) COMMENT='Domínio para premiações (opcional)';
ALTER TABLE `aluguel` ADD CONSTRAINT `aluguel_fk1` FOREIGN KEY (`id_filme`) REFERENCES `filme`(`id`);
ALTER TABLE `aluguel` ADD CONSTRAINT `aluguel_fk3` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios`(`id`);
ALTER TABLE `filme` ADD CONSTRAINT `filme_fk1` FOREIGN KEY (`genero`) REFERENCES `generos`(`id`);
ALTER TABLE `filme` ADD CONSTRAINT `filme_fk2` FOREIGN KEY (`faixa_etaria`) REFERENCES `faixas_etarias`(`id`);
ALTER TABLE `filme` ADD CONSTRAINT `filme_fk3` FOREIGN KEY (`diretor`) REFERENCES `diretores`(`id`);
ALTER TABLE `filme` ADD CONSTRAINT `filme_fk5` FOREIGN KEY (`premiacao`) REFERENCES `premiacoes`(`id`);