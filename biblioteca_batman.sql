-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 30/06/2026 às 03:53
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `biblioteca_batman`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `acervo`
--

CREATE TABLE `acervo` (
  `id` int(11) NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `tipo` enum('livro','filme','jogo') NOT NULL,
  `ano_lancamento` int(11) DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `imagem` varchar(255) DEFAULT 'https://via.placeholder.com/150'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `acervo`
--

INSERT INTO `acervo` (`id`, `titulo`, `tipo`, `ano_lancamento`, `descricao`, `imagem`) VALUES
(1, 'Batman: O Cavaleiro das Trevas', 'filme', 2008, 'Com a ajuda de Gordon e Dent, Batman mantém a ordem em Gotham, até a chegada do caos com o Coringa.', 'https://m.media-amazon.com/images/I/818kV9+6dtL._AC_SX342_.jpg'),
(2, 'Batman: Ano Um', 'livro', 1987, 'A clássica história em quadrinhos que redefine a icônica origem de Bruce Wayne como o vigilante mascarado.', 'https://m.media-amazon.com/images/I/81b2H6pP7oL._AC_SX342_.jpg'),
(3, 'The Batman', 'filme', 2022, 'Bruce Wayne investiga a corrupção oculta e os crimes do Charada na elite da cidade de Gotham.', 'https://m.media-amazon.com/images/I/81I-uS6P7WL._AC_SX342_.jpg'),
(4, 'Batman: Arkham Knight', 'jogo', 2015, 'O Espantalho retorna para reunir uma equipe impressionante de supervilões e destruir o Batman de vez.', 'https://m.media-amazon.com/images/I/71stbUasGZL._AC_SX342_.jpg'),
(5, 'Batman: A Piada Mortal', 'livro', 1988, 'Uma análise psicológica profunda e brutal sobre o limite da sanidade entre o herói e o Coringa.', 'https://m.media-amazon.com/images/I/91M8p729fRL._AC_SX342_.jpg'),
(6, 'Batman: Arkham Asylum', 'jogo', 2009, 'Batman se vê preso no coração do hospital psiquiátrico enfrentando uma rebelião liderada pelo Coringa.', 'https://m.media-amazon.com/images/I/51H7M22KV7L._AC_SX342_.jpg');

-- --------------------------------------------------------

--
-- Estrutura para tabela `mensagens`
--

CREATE TABLE `mensagens` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `remetente` enum('usuario','chatbot') NOT NULL,
  `mensagem` text NOT NULL,
  `enviado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `mensagens`
--

INSERT INTO `mensagens` (`id`, `usuario_id`, `remetente`, `mensagem`, `enviado_em`) VALUES
(1, 3, 'usuario', '1', '2026-06-24 21:39:12'),
(2, 3, 'chatbot', 'Por favor, reporte falhas tecnológicas diretamente ao Sr. Lucius Fox no laboratório da Divisão de Ciências Aplicadas.', '2026-06-24 21:39:12'),
(3, 3, 'usuario', '2', '2026-06-24 21:39:24'),
(4, 3, 'chatbot', 'Todo o nosso acervo ativo está listado no painel esquerdo da sua tela.', '2026-06-24 21:39:24'),
(5, 3, 'usuario', '3', '2026-06-24 21:51:48'),
(6, 3, 'chatbot', 'O Comissário Gordon não está disponível. O Bat-Sinal foi acionado.', '2026-06-24 21:51:48'),
(7, 3, 'usuario', '6', '2026-06-24 21:51:59'),
(8, 3, 'chatbot', 'Entendo... Registrei sua solicitação no sistema operacional do Batcomputador. Deseja algo mais?', '2026-06-24 21:51:59'),
(9, 3, 'usuario', '8', '2026-06-24 21:52:08'),
(10, 3, 'chatbot', 'Entendo... Registrei sua solicitação no sistema operacional do Batcomputador. Deseja algo mais?', '2026-06-24 21:52:08'),
(11, 4, 'usuario', '1', '2026-06-25 01:06:30'),
(12, 4, 'chatbot', 'Compreendo perfeitamente, senhor. No entanto, meus sistemas locais do Batcomputador não possuem uma resposta exata para essa questão no momento. Gostaria que eu registrasse um chamado formal para o suporte avançado?', '2026-06-25 01:06:30'),
(13, 4, 'usuario', 'me indique um livro', '2026-06-25 01:06:53'),
(14, 4, 'chatbot', 'Temos excelentes obras escritas, senhor. \'Batman: Ano Um\' de Frank Miller está disponível em nossa biblioteca e detalha com precisão os primeiros passos do vigilante em Gotham.', '2026-06-25 01:06:53'),
(15, 4, 'usuario', ' qual é o melhor filme do batman', '2026-06-25 01:07:18'),
(16, 4, 'chatbot', 'Entendido, senhor. Recomendo fortemente que verifique a nossa seção de detalhes sobre o filme \'Batman: O Cavaleiro das Trevas (2008)\'. É considerada uma das peças mais brilhantes do nosso acervo.', '2026-06-25 01:07:18'),
(17, 4, 'usuario', '  me fale sobre ocoringa', '2026-06-25 01:07:35'),
(18, 4, 'chatbot', 'Compreendo perfeitamente, senhor. No entanto, meus sistemas locais do Batcomputador não possuem uma resposta exata para essa questão no momento. Gostaria que eu registrasse um chamado formal para o suporte avançado?', '2026-06-25 01:07:35'),
(19, 4, 'usuario', 'me de o melhor jogo', '2026-06-25 01:14:33'),
(20, 4, 'chatbot', 'Compreendo perfeitamente, senhor. No entanto, meus sistemas locais do Batcomputador não possuem uma resposta exata para essa questão no momento. Gostaria que eu registrasse um chamado formal para o suporte avançado?', '2026-06-25 01:14:33'),
(21, 5, 'usuario', 'aju', '2026-06-25 01:35:50'),
(22, 5, 'chatbot', 'Compreendo, senhor. Contudo, meus sistemas locais não têm uma resposta exata para isso. Deseja registrar um chamado?', '2026-06-25 01:35:50'),
(23, 5, 'usuario', 'ajuda', '2026-06-25 01:36:01'),
(24, 5, 'chatbot', 'Com certeza, senhor. Digite \'filme\', \'livro\' ou \'jogo\' para recomendações, ou relate problemas sobre \'equipamento\'.', '2026-06-25 01:36:01'),
(25, 5, 'usuario', 'jogo', '2026-06-25 01:36:16'),
(26, 5, 'chatbot', 'No quesito interativo, \'Batman: Arkham Knight (2015)\' é uma experiência indispensável nos simuladores corporativos.', '2026-06-25 01:36:16'),
(27, 5, 'usuario', '3', '2026-06-25 01:41:38'),
(28, 5, 'chatbot', 'Compreendo, senhor. Contudo, meus sistemas locais não têm uma resposta exata para isso. Deseja registrar um chamado?', '2026-06-25 01:41:38'),
(29, 7, 'usuario', 'ajuda', '2026-06-30 01:17:00'),
(30, 7, 'chatbot', 'Peço sinceras desculpas, senhor, mas estou enfrentando uma instabilidade técnica no Batcomputador no momento. Como posso ajudar o senhor de outra forma?', '2026-06-30 01:17:00'),
(31, 7, 'usuario', 'ajuda', '2026-06-30 01:24:27'),
(32, 7, 'chatbot', 'Peço sinceras desculpas, senhor, mas estou enfrentando uma instabilidade técnica na conexão externa do Batcomputador. Como posso ajudá-lo manualmente no momento?', '2026-06-30 01:24:27'),
(33, 7, 'usuario', 'Ajuda', '2026-06-30 01:28:13'),
(34, 7, 'chatbot', 'Peço sinceras desculpas, senhor, mas estou enfrentando uma instabilidade técnica na conexão externa do Batcomputador. Como posso ajudá-lo manualmente no momento?', '2026-06-30 01:28:13'),
(35, 7, 'usuario', 'Ajuda', '2026-06-30 01:34:01'),
(36, 7, 'chatbot', 'Senhor(a), é com grande prazer que me coloco à sua disposição. Como mordomo da Wayne Enterprises e servidor fiel de Batman, ofereço toda a assistência que julgar necessária. Poderia, por favor, indicar sobre qual assunto ou tarefa particular deseja que eu lhe auxilie? Estou aqui para servi-lo(a) da forma mais eficiente e cortês possível.', '2026-06-30 01:34:01'),
(37, 8, 'usuario', 'ajuda', '2026-06-30 01:35:26'),
(38, 8, 'chatbot', 'Senhor, estou à disposição para o que o senhor necessitar. Poderia, por gentileza, indicar sobre qual assunto ou tarefa gostaria de receber auxílio? Seja dúvida sobre a biblioteca do Batman, questões relativas à Gotham City, campanhas de segurança, ou qualquer outro tópico, ficarei honrado em atendê‑lo com as informações mais precisas e úteis que possuo. Como seu fiel mordomo, estou aqui para servi‑lo com a devida cortesia e diligência.', '2026-06-30 01:35:26');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `email`, `senha`, `criado_em`) VALUES
(1, 'gui ', 'gsantosmaria07@gmail.com', '$2b$10$5uKlIAXReWdMW3SXiTPHy.RPYvq1eKvL6AK1IVOsLXzRsyHGWcD9C', '2026-06-24 21:28:42'),
(3, 'gui ', 'guiduke@gmail.com', '$2b$10$6rq503U8pXsjn/2gGbmCsO2szlloQYxltmlKR0Na3j7JMd/qEyzPy', '2026-06-24 21:33:10'),
(4, 'gsa', 'gsae@gmail.com', '$2b$10$QJtSTWAYhAtXnTjZ4ECwWOIeXh.YAVyU1LRNG4h89NwIIyzDCYKpq', '2026-06-25 01:06:15'),
(5, 'ddcdcd', 'joaos@gmail.com', '$2b$10$IDNTonpbhaX0q2.GXNASP.mKG1pTOJoPK/mExz1G0d5PN3sK9QNwW', '2026-06-25 01:35:42'),
(7, 'uiijjjj', 'gik@gmail.com', '$2b$10$yjkuQYvud2iTpE00hotsYu/5wBuxOIVWI323tcOMF0nvUs/JRcNKW', '2026-06-30 01:16:48'),
(8, 'titan', 'gika@gmail.com', '$2b$10$rlLegQw5kWVXrkyNjViIMuraP.lKaZWG1i/1y7yhdhmLAWZYxLg4C', '2026-06-30 01:35:14');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `acervo`
--
ALTER TABLE `acervo`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `mensagens`
--
ALTER TABLE `mensagens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `acervo`
--
ALTER TABLE `acervo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `mensagens`
--
ALTER TABLE `mensagens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `mensagens`
--
ALTER TABLE `mensagens`
  ADD CONSTRAINT `mensagens_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
