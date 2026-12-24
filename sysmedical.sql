-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 09-Out-2020 às 23:22
-- Versão do servidor: 10.1.38-MariaDB
-- versão do PHP: 7.3.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sysmedical`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `atendimentos`
--

CREATE TABLE `atendimentos` (
  `id` int(11) NOT NULL,
  `descricao` varchar(60) NOT NULL,
  `valor` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `atendimentos`
--

INSERT INTO `atendimentos` (`id`, `descricao`, `valor`) VALUES
(1, 'Consulta Pediatra', '120.00'),
(3, 'Exame', '900000.00'),
(4, 'Cirurgia Estetica', '60000.00');

-- --------------------------------------------------------

--
-- Estrutura da tabela `consultas`
--

CREATE TABLE `consultas` (
  `id` int(11) NOT NULL,
  `data` date NOT NULL,
  `hora` time NOT NULL,
  `paciente` int(11) NOT NULL,
  `tipo_atendimento` int(11) NOT NULL,
  `medico` int(11) NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `pagamento_confirmado` varchar(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `consultas`
--

INSERT INTO `consultas` (`id`, `data`, `hora`, `paciente`, `tipo_atendimento`, `medico`, `valor`, `pagamento_confirmado`) VALUES
(3, '2021-02-14', '00:00:19', 4, 1, 27, '900000.00', 'NÃ£o'),
(4, '2022-03-09', '10:00:00', 4, 1, 16, '900000.00', 'NÃ£o'),
(5, '2020-10-14', '15:00:00', 5, 1, 19, '120.00', 'NÃ£o'),
(6, '2026-02-10', '11:00:00', 4, 4, 23, '60000.00', 'NÃ£o'),
(7, '2020-10-09', '17:00:00', 6, 3, 8, '900000.00', 'NÃ£o'),
(8, '2020-10-09', '17:00:00', 6, 3, 8, '900000.00', 'NÃ£o'),
(9, '2020-10-11', '17:00:00', 6, 3, 8, '900000.00', 'NÃ£o'),
(10, '2020-10-09', '11:00:00', 6, 1, 8, '120.00', 'NÃ£o'),
(11, '2020-10-09', '12:00:00', 3, 4, 2, '60000.00', 'NÃ£o'),
(12, '2020-10-09', '17:00:00', 3, 1, 18, '120.00', 'NÃ£o'),
(15, '2020-10-20', '14:00:00', 5, 1, 12, '120.00', 'NÃ£o'),
(16, '2020-10-20', '14:00:00', 5, 1, 12, '120.00', 'NÃ£o'),
(17, '2020-10-20', '14:00:00', 5, 1, 12, '120.00', 'NÃ£o'),
(19, '2020-10-31', '19:00:00', 3, 3, 21, '900000.00', 'NÃ£o'),
(20, '2020-10-01', '14:00:00', 6, 1, 2, '120.00', 'NÃ£o'),
(21, '2020-10-20', '16:00:00', 5, 1, 19, '120.00', 'NÃ£o'),
(22, '2021-01-01', '11:00:00', 4, 3, 7, '900000.00', 'NÃ£o'),
(23, '2020-10-09', '12:00:00', 5, 4, 8, '60000.00', 'NÃ£o'),
(24, '2020-10-09', '20:50:00', 6, 4, 26, '60000.00', 'NÃ£o'),
(25, '2020-10-09', '18:00:00', 6, 3, 23, '900000.00', 'NÃ£o'),
(26, '2020-10-09', '16:00:00', 4, 4, 26, '60000.00', 'NÃ£o'),
(27, '2020-10-09', '17:00:00', 6, 3, 26, '900000.00', 'NÃ£o');

-- --------------------------------------------------------

--
-- Estrutura da tabela `especializacoes`
--

CREATE TABLE `especializacoes` (
  `id` int(11) NOT NULL,
  `nome` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `especializacoes`
--

INSERT INTO `especializacoes` (`id`, `nome`) VALUES
(1, 'Pediatra'),
(3, 'Ortopedista'),
(4, 'clÃ­nico Geral'),
(5, 'CiÃºrgiÃ£o');

-- --------------------------------------------------------

--
-- Estrutura da tabela `medicos`
--

CREATE TABLE `medicos` (
  `id` int(11) NOT NULL,
  `nome` varchar(30) NOT NULL,
  `especialidade` int(11) NOT NULL,
  `crm` varchar(20) NOT NULL,
  `cpf` varchar(20) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `email` varchar(25) NOT NULL,
  `turno` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `medicos`
--

INSERT INTO `medicos` (`id`, `nome`, `especialidade`, `crm`, `cpf`, `telefone`, `email`, `turno`) VALUES
(2, 'Domingos Kandenbe', 5, 'nmmm', '333.333.333-44', '(77) 878', 'domi@gmail.com', 'Tarde'),
(4, 'Maria', 1, '7878', '667', '(56) 56', 'maria@gmail.com', ''),
(6, 'Pedro', 1, '677', '333.333.333-49', '(77) 878', 'pedro@gmail.com', ''),
(7, 'Luzia Agostinho', 1, 'nmmm', '333.333.333-43', '(98) 76546-37', 'ingrid@gmail.com', ''),
(8, 'Bela', 1, 'jkvkfkf', '112.222.223-3', '(99) 99999-9999', 'bela@gmail.com', 'Noite'),
(11, 'Paula Manuel', 1, 'nmmm', '889', '(45) 64374', 'paula@gmail.com', ''),
(12, 'Chiquinho', 1, '1122', '222', '(22) 2', 'chiquinho@gmail.com', 'Noite'),
(13, 'Laura Ma', 1, '123', '123', '(99) 99999-9999', 'laura@gmail.com', ''),
(16, 'Luzia Ambriz Agostinho', 3, 'nmmm', '333.333.333-42', '(98) 76546-37', 'ingrid@gmail.com', ''),
(18, 'Irina Neto', 4, '677', '333.333.36', '(77) 87899-9999', 'irina@gmail.com', 'ManhÃ£'),
(19, 'Tania', 1, '111', '199.519.95', '', 'tania@gmail.com', 'ManhÃ£'),
(20, 'Santito', 3, '677', '123.43', '(98) 87747-4', 'sa@gmail.com', 'ManhÃ£'),
(21, 'Rita', 4, '677', '199.5', '(11) 111', 'rita@gmail.com', 'ManhÃ£'),
(22, 'Domingos Kandenbe', 5, 'nmmm', '132', '(99) 99999-9999', 'hh@gmail.com', 'ManhÃ£'),
(23, 'Ludi', 4, '677', '333.333.333-00', '(77) 878', 'ludi@gmail.com', 'ManhÃ£'),
(25, 'Domingos Kandenbe', 5, '677', '118.7', '(11', 'hhdf@gmail.com', 'ManhÃ£'),
(26, 'Carla Silva', 4, 'nmmm', '33', '(12', 'carlasilva@gmail.com', 'Tarde'),
(27, 'Vina Pedro', 5, '111', '10', '(12', 'vina@gmail.com', 'Tarde'),
(28, 'Marta', 3, '11122', '111.1', '(77) 878', 'marta@gmail.com', 'Noite');

-- --------------------------------------------------------

--
-- Estrutura da tabela `pacientes`
--

CREATE TABLE `pacientes` (
  `id` int(11) NOT NULL,
  `nome` varchar(35) NOT NULL,
  `cpf` varchar(20) NOT NULL,
  `rg` varchar(20) NOT NULL,
  `telefone` varchar(18) NOT NULL,
  `email` varchar(35) NOT NULL,
  `data_nasc` date NOT NULL,
  `idade` int(11) NOT NULL,
  `estado_civil` varchar(15) NOT NULL,
  `sexo` varchar(20) NOT NULL,
  `endereco` varchar(120) DEFAULT NULL,
  `obs` varchar(350) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `pacientes`
--

INSERT INTO `pacientes` (`id`, `nome`, `cpf`, `rg`, `telefone`, `email`, `data_nasc`, `idade`, `estado_civil`, `sexo`, `endereco`, `obs`) VALUES
(3, 'Irina Neto', '111.111.111-11', '11122', '(11) 11111-11', 'carlosneto@gmail.com', '2003-01-12', 17, 'ViÃºvo', 'Feminino', 'ss', 'fofoqueira'),
(4, 'Sonia', '333.333.333-44', '11122', '(12', 'hh@gmail.com', '1994-08-08', 26, 'Casado', 'Feminino', 'Panguila', 'Dor de CabeÃ§a'),
(5, 'Natalia', '222.2', '111229', '(99) 99999-9999', 'natalia@gmail.com', '1998-07-14', 22, 'Casado', 'Feminino', 'Angola', 'MalÃ¡ria'),
(6, 'Holga', '222.1', '89', '(12', 'holga@gmail.com', '1989-12-28', 30, 'ViÃºvo', 'Feminino', 'Portugal', 'Anemia');

-- --------------------------------------------------------

--
-- Estrutura da tabela `recepcionistas`
--

CREATE TABLE `recepcionistas` (
  `id` int(11) NOT NULL,
  `nome` varchar(35) NOT NULL,
  `cpf` varchar(20) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `email` varchar(30) NOT NULL,
  `turno` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `recepcionistas`
--

INSERT INTO `recepcionistas` (`id`, `nome`, `cpf`, `telefone`, `email`, `turno`) VALUES
(1, 'Toni estraga', '123.456.789-87', '(00) 00000-0000', 'toni@gmail.com', 'ManhÃ£'),
(4, 'Pedro Kandengue', '112.2', '(32) 22234', '', 'Tarde'),
(7, 'Kala', '000.000.000-23', '(00) 00000-0000', 'kala@gmail.com', 'Noite'),
(10, 'paula ', '000.5', '(00) 00000-0000', 'paula@gmail.com', 'ManhÃ£'),
(11, 'xinha', '111.1', '(11) 22', 'xinha@gmail.com', 'Tarde');

-- --------------------------------------------------------

--
-- Estrutura da tabela `utilizadores`
--

CREATE TABLE `utilizadores` (
  `id` int(11) NOT NULL,
  `nome` varchar(30) NOT NULL,
  `utilizador` varchar(40) NOT NULL,
  `senha` varchar(200) NOT NULL,
  `senha_original` varchar(25) NOT NULL,
  `nivel` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `utilizadores`
--

INSERT INTO `utilizadores` (`id`, `nome`, `utilizador`, `senha`, `senha_original`, `nivel`) VALUES
(2, 'Irina Neto', 'irinaneto@gmail.com', '123', '123', 'medico'),
(8, 'Carlos neto', 'carlosneto@neto.gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin'),
(9, 'Domingos Kandenbe', 'domingos@gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin'),
(10, 'Filomena AdÃ£o', 'filome2@gmail.com', '827ccb0eea8a706c4c34a16891f84e7b', '12345', 'admin'),
(11, 'Garcia CortezÃ£o', 'garcia@gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin'),
(13, 'Bonifacio Candudo', 'boni@gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin'),
(14, 'Gilberto Ferreira', 'ferreira@gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin'),
(15, 'Luzia Agostinho', 'luzia@gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin'),
(16, 'Roodney Luvau', 'rodney@gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin'),
(18, 'Jo', 'jo@gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin'),
(20, 'Maura', 'maura@gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin'),
(24, 'paula ', 'paula@gmail.com', 'd39934ce111a864abf40391f3da9cdf5', '0005', 'Recepcionista'),
(25, 'Marta', 'marta@gmail.com', 'b59c67bf196a4758191e42f76670ceba', '1111', 'Medico'),
(26, 'xinha', 'xinha@gmail.com', 'b59c67bf196a4758191e42f76670ceba', '1111', 'Recepcionista');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `atendimentos`
--
ALTER TABLE `atendimentos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `consultas`
--
ALTER TABLE `consultas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `especializacoes`
--
ALTER TABLE `especializacoes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `medicos`
--
ALTER TABLE `medicos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pacientes`
--
ALTER TABLE `pacientes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `recepcionistas`
--
ALTER TABLE `recepcionistas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `utilizadores`
--
ALTER TABLE `utilizadores`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `atendimentos`
--
ALTER TABLE `atendimentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `consultas`
--
ALTER TABLE `consultas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `especializacoes`
--
ALTER TABLE `especializacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `medicos`
--
ALTER TABLE `medicos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `pacientes`
--
ALTER TABLE `pacientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `recepcionistas`
--
ALTER TABLE `recepcionistas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `utilizadores`
--
ALTER TABLE `utilizadores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
