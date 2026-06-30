const express = require('express');
const mysql = require('mysql2');
const cors = require('cors');
const bcrypt = require('bcryptjs');

const app = express();
app.use(cors());
app.use(express.json());

// Conexão com o Banco de Dados MySQL
const db = mysql.createConnection({
    host: 'localhost',
    user: 'root',
    password: '', // Insira sua senha do MySQL aqui se houver
    database: 'biblioteca_batman'
});

db.connect((err) => {
    if (err) {
        console.error('Erro crítico: Falha na conexão com o Banco de Dados MySQL:', err.message);
    } else {
        console.log('Conectado com sucesso ao banco biblioteca_batman.');
    }
});

// --- ROTAS DE AUTENTICAÇÃO ---

// Registro de Usuário (Cadastro)
app.post('/api/cadastro', async (req, res) => {
    const { nome, email, senha } = req.body;
    if (!nome || !email || !senha) return res.status(400).json({ erro: 'Preencha todos os campos!' });

    try {
        const salt = await bcrypt.genSalt(10);
        const senhaCripto = await bcrypt.hash(senha, salt);

        const sql = 'INSERT INTO usuarios (nome, email, senha) VALUES (?, ?, ?)';
        db.query(sql, [nome, email, senhaCripto], (err, result) => {
            if (err) {
                if (err.code === 'ER_DUP_ENTRY') return res.status(400).json({ erro: 'Este e-mail já está cadastrado.' });
                return res.status(500).json({ erro: 'Erro interno ao salvar usuário.' });
            }
            res.status(201).json({ usuario: { id: result.insertId, nome, email } });
        });
    } catch (e) {
        res.status(500).json({ erro: 'Erro no servidor.' });
    }
});

// Login de Usuário
app.post('/api/login', (req, res) => {
    const { email, senha } = req.body;
    if (!email || !senha) return res.status(400).json({ erro: 'E-mail e senha são obrigatórios.' });

    const sql = 'SELECT * FROM usuarios WHERE email = ?';
    db.query(sql, [email], async (err, results) => {
        if (err) return res.status(500).json({ erro: 'Erro de conexão com o banco.' });
        if (results.length === 0) return res.status(404).json({ erro: 'Usuário não cadastrado.' });

        const usuario = results[0];
        const senhaValida = await bcrypt.compare(senha, usuario.senha);
        if (!senhaValida) return res.status(401).json({ erro: 'Senha incorreta.' });

        res.json({ usuario: { id: usuario.id, nome: usuario.nome, email: usuario.email } });
    });
});

// --- ROTA DA BIBLIOTECA ---
app.get('/api/acervo', (req, res) => {
    db.query('SELECT * FROM acervo', (err, results) => {
        if (err) return res.status(500).json({ erro: 'Não foi possível buscar o acervo.' });
        res.json(results);
    });
});

// --- CHATBOT INTELIGENTE REAL (MÉTODO GET ESTÁVEL) ---
async function pedirRespostaAIAberta(mensagem) {
    try {
        const sistemaPrompt = "Você é o Alfred Pennyworth, o mordomo leal do Batman. Você deve responder a qualquer pergunta do usuário de forma extremamente educada, prestativa e formal (usando termos como 'Senhor' ou 'Senhorita'). Você está no sistema de suporte da Wayne Enterprises e tem total conhecimento sobre a biblioteca do Batman e Gotham City, mas pode e deve responder sobre QUALQUER assunto que o usuário perguntar de forma inteligente.";
        
        // Requisição GET estruturada com tratamento correto de caracteres especiais
        const url = `https://text.pollinations.ai/${encodeURIComponent(mensagem)}?system=${encodeURIComponent(sistemaPrompt)}&model=openai`;

        const response = await global.fetch(url);

        if (!response.ok) throw new Error(`Erro HTTP: ${response.status}`);
        
        const textoResposta = await response.text();
        return textoResposta;
    } catch (error) {
        console.error("DETALHE DO ERRO DA IA NO TERMINAL:", error);
        return "Peço sinceras desculpas, senhor, mas estou enfrentando uma instabilidade técnica na conexão externa do Batcomputador. Como posso ajudá-lo manualmente no momento?";
    }
}

// Rota para processar o Chat do Suporte
app.post('/api/suporte', async (req, res) => {
    const { usuario_id, message, mensagem } = req.body;
    
    // Suporte para aceitar tanto 'mensagem' quanto 'message' vindos do frontend
    const textoMensagem = mensagem || message;

    if(!usuario_id || !textoMensagem) return res.status(400).json({ erro: 'Dados inválidos.' });

    const respostaBot = await pedirRespostaAIAberta(textoMensagem);
    const sqlInsert = 'INSERT INTO mensagens (usuario_id, remetente, mensagem) VALUES (?, ?, ?)';
    
    db.query(sqlInsert, [usuario_id, 'usuario', textoMensagem], (err) => {
        if (err) return res.status(500).json({ erro: 'Erro ao salvar histórico do usuário.' });

        db.query(sqlInsert, [usuario_id, 'chatbot', respostaBot], (err) => {
            if (err) return res.status(500).json({ erro: 'Erro ao salvar histórico do bot.' });
            res.json({ respostaBot });
        });
    });
});

// Buscar histórico de mensagens
app.get('/api/suporte/historico/:usuario_id', (req, res) => {
    const { usuario_id } = req.params;
    const sql = 'SELECT remetente, mensagem FROM mensagens WHERE usuario_id = ? ORDER BY id ASC';
    
    db.query(sql, [usuario_id], (err, results) => {
        if (err) return res.status(500).json({ erro: 'Erro ao resgatar histórico.' });
        res.json(results);
    });
});

app.listen(3000, () => {
    console.log('Servidor Gotham ativo na porta 3000.');
});