-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3378
-- Tempo de geração: 26/11/2026 às 16:40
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
-- Banco de dados: `taskflow`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `chamados`
--

CREATE TABLE `chamados` (
  `id` int(11) NOT NULL,
  `codigo` varchar(20) NOT NULL,
  `titulo` varchar(160) NOT NULL,
  `modulo` varchar(60) NOT NULL,
  `resumo` varchar(255) NOT NULL,
  `descricao` text NOT NULL,
  `esperado` text NOT NULL,
  `obtido` text NOT NULL,
  `severidade` enum('Baixa','Média','Alta','Crítica') NOT NULL,
  `prioridade` enum('Baixa','Média','Alta','Urgente') NOT NULL,
  `status` enum('Aberto','Resolvido') NOT NULL DEFAULT 'Aberto',
  `causa` text DEFAULT NULL,
  `correcao` text DEFAULT NULL,
  `arquivo` varchar(255) DEFAULT NULL,
  `resultado` varchar(60) DEFAULT NULL,
  `testes` text DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp(),
  `fechado_em` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `chamados`
--

INSERT INTO `chamados` (`id`, `codigo`, `titulo`, `modulo`, `resumo`, `descricao`, `esperado`, `obtido`, `severidade`, `prioridade`, `status`, `causa`, `correcao`, `arquivo`, `resultado`, `testes`, `criado_em`, `fechado_em`) VALUES
(1, 'TF-001', 'Erro ao cadastrar tarefa', 'Cadastro', 'O formulário retorna erro ao gravar.', 'Preencha os campos obrigatórios de uma nova tarefa e clique em Gravar.', 'A tarefa deve ser salva e aparecer na listagem.', 'O sistema retorna ao formulário sem cadastrar.', 'Alta', 'Alta', 'Resolvido', 'Validação no processo do formulario estava invertida', 'Alteração do operador lógico para verificar campos obrigatórios', 'salvar.php', 'Correção validada', 'Preenchido o formulário de nova tarefa com dados válidos e acionado o botão \"Gravar tarefa\". O registro foi persistido no banco de dados e exibido corretamente na listagem.', '2026-11-26 14:19:10', '2026-11-26 12:01:49'),
(2, 'TF-002', 'Filtro apresenta resultado incorreto', 'Listagem', 'O filtro não respeita o status selecionado.', 'Selecione Em andamento e clique em Filtrar. Compare os status exibidos.', 'Somente tarefas do status escolhido.', 'A listagem apresenta tarefas pendentes mesmo selecionando outro status.', 'Média', 'Média', 'Resolvido', 'Falta dos comandos no código', 'Inclusão dos comandos para diferentes status no código', 'index.php', 'Correção validada', 'Teste com diferentes status e mesmo resultado', '2026-11-26 14:19:10', '2026-11-26 11:35:23'),
(3, 'TF-003', 'Indicador de prioridade incorreto', 'Dashboard', 'A quantidade de tarefas prioritárias não corresponde aos registros.', 'Compare tarefas de prioridade Alta na listagem com o indicador do Dashboard.', 'Contar somente tarefas Alta.', 'O indicador inclui também tarefas Média.', 'Média', 'Média', 'Resolvido', 'Inclusão de \'Média\' na query', 'Exclusão de \'Média\' da query', 'index.php', 'Correção validada', 'Utilização com o contador com e sem a \'Média\' incluida', '2026-11-26 14:19:10', '2026-11-26 11:53:26'),
(4, 'TF-004', 'Edição não atualiza o status', 'Edição', 'Após editar, o status permanece com valor anterior.', 'Edite uma tarefa, altere o status e grave. Reabra a tarefa.', 'Todos os campos alterados devem ser persistidos.', 'O status não é atualizado.', 'Alta', 'Alta', 'Resolvido', 'A instrução SQL UPDATE não enviava a coluna \'status\'', 'inclusão do status na consulta PDO', 'salvar.php', 'Correção validada', 'Envio do form e validação pós-envio dos dados', '2026-11-26 14:19:10', '2026-11-26 12:03:38'),
(5, 'TF-005', 'Contagem de concluídas incorreta', 'Dashboard', 'O Dashboard não contabiliza corretamente tarefas concluídas.', 'Altere uma tarefa para Concluída e confira o indicador.', 'A quantidade deve refletir a alteração.', 'A contagem permanece incorreta.', 'Alta', 'Alta', 'Resolvido', 'Erro de sintaxe no query', 'Correção de sintaxe \"Concluído\"->\"Concluída\"', 'index.php', 'Correção validada', 'Com e sem a correção', '2026-11-26 14:19:10', '2026-11-26 11:55:07'),
(6, 'TF-006', 'Exclusão sem confirmação', 'Exclusão', 'A tarefa é removida imediatamente ao clicar em Excluir.', 'Na listagem, clique em Excluir e observe se há confirmação.', 'Solicitar confirmação antes de excluir.', 'A tarefa é excluída diretamente.', 'Baixa', 'Baixa', 'Resolvido', 'Falta de comando \"onclick confirm\" na botão', 'adição do \"confirm\" no botão', 'index.php', 'Correção validada', 'Presionamento do botão \"excluir\" e surgimento da janela de confirmação, após o click no \"sim\" tarefa é deletada com sucesso', '2026-11-26 14:19:10', '2026-11-26 12:23:13');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tarefas`
--

CREATE TABLE `tarefas` (
  `id` int(11) NOT NULL,
  `titulo` varchar(120) NOT NULL,
  `descricao` text DEFAULT NULL,
  `responsavel` varchar(100) NOT NULL,
  `categoria` varchar(60) NOT NULL DEFAULT 'Geral',
  `prazo` date NOT NULL,
  `prioridade` enum('Baixa','Média','Alta') NOT NULL DEFAULT 'Média',
  `status` enum('Pendente','Em andamento','Concluída') NOT NULL DEFAULT 'Pendente',
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `tarefas`
--

INSERT INTO `tarefas` (`id`, `titulo`, `descricao`, `responsavel`, `categoria`, `prazo`, `prioridade`, `status`, `criado_em`) VALUES
(11, 'Atualizar documentação', 'Revisar guia.', 'Rafael', 'Documentação', '2026-11-30', 'Baixa', 'Pendente', '2026-11-26 15:18:23'),
(13, 'Organizar categorias', 'Padronizar categorias.', 'Lucas', 'Organização', '2026-12-01', 'Baixa', 'Concluída', '2026-11-26 15:18:23'),
(15, 'Revisar permissões', 'Verificar acesso.', 'Pedro', 'Suporte', '2026-12-02', 'Média', 'Concluída', '2026-11-26 15:18:23');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `chamados`
--
ALTER TABLE `chamados`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Índices de tabela `tarefas`
--
ALTER TABLE `tarefas`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `chamados`
--
ALTER TABLE `chamados`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `tarefas`
--
ALTER TABLE `tarefas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
