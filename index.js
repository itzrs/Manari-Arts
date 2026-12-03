const express = require('express');
const app = express();
const mysql = require ('mysql2');

const db = mysql.createConnection({
    host: 'localhost',
    user: 'root',
    password: 'maria86752009_',
    database: 'catalogo',
    dateStrings: true,
});

db.connect((erro) => {
    if (erro) {
        console.error('Algo deu errado', erro);
    } else {
        console.log('Deu certo! Uhuul');
        
        db.query('SET autocommit = 1');
    }
});


let lista = [
    {titulo: "Recomendação de arte", descricao: "desenho1"},
    {titulo: "Recomendação de arte", descricao: "desenho2"}
];
     

app.use(express.json());
app.use(express.static(__dirname));

app.get('/api/lista', (req, res) => {
    db.query('SELECT * FROM desenho', (erro, resultado) => {
        if (erro || !resultado || resultado.length === 0) {
            return res.json(lista);
        }
        return res.json(resultado);
    });
});


app.post('/api/cadastro', (req, res) => {
    const { nome, email, tipo, dataNascimento, cpf, localizacao } = req.body;

    if (tipo === 'artista') {
        const sqlArtista = "INSERT INTO artista (Nome, DataNascimento, CPF, Localizacao) VALUES (?, ?, ?, ?)";
        db.query(sqlArtista, [nome, dataNascimento, cpf, localizacao || null], (err, result) => {
            if (err) {
                console.error('Erro ao cadastrar artista:', err);
                return res.status(500).json({ erro: 'Erro ao cadastrar artista no banco' });
            }

            const novoIdArtista = result.insertId;

            
            const sqlEmail = "INSERT INTO emailartista (email, artista_idArtista) VALUES (?, ?)";
            db.query(sqlEmail, [email, novoIdArtista], (errEmail) => {
                if (errEmail) console.error('Erro ao salvar email do artista:', errEmail);
                

                res.status(201).json({ mensagem: 'Artista cadastrado!', idArtista: novoIdArtista });
            });
        });
    } else {
        const sqlVisitante = "INSERT INTO visitante (Nome, DataNascimento, CPF, Localizacao) VALUES (?, ?, ?, ?)";
        db.query(sqlVisitante, [nome, dataNascimento, cpf, localizacao || null], (err, result) => {
            if (err) {
                console.error('Erro ao cadastrar visitante:', err);
                return res.status(500).json({ erro: 'Erro ao cadastrar visitante' });
            }
            const novoIdVisitante = result.insertId;
            const sqlEmailVis = "INSERT INTO emailvisitante (Email, visitante_idVisitante) VALUES (?, ?)";
            db.query(sqlEmailVis, [email, novoIdVisitante], () => {
                res.status(201).json({ mensagem: 'Visitante cadastrado!' });
            });
        });
    }
});

app.post('/api/lista', (req, res) => {
    const { titulo, imagem, descricao, MaterialUsado, categoria, Artista_idArtista } = req.body;

    const sqlBuscaArtista = "SELECT idArtista FROM artista WHERE idArtista = ? UNION SELECT idArtista FROM artista LIMIT 1";

    db.query(sqlBuscaArtista, [Artista_idArtista || 0], (errBusca, resArtista) => {
        if (errBusca || resArtista.length === 0) {
            return res.status(500).json({ erro: 'Nenhum artista encontrado no banco' });
        }

        const idArtistaValido = resArtista[0].idArtista;

        const sql = `INSERT INTO desenho (titulo, imagem, descricao, MaterialUsado, categoria, datadesenho, Artista_idArtista) 
                     VALUES (?, ?, ?, ?, ?, CURDATE(), ?)`;
        const valores = [titulo, imagem, descricao, MaterialUsado, categoria || 'pintado', idArtistaValido];

        db.query(sql, valores, (erro, resultado) => {
            if (erro) {
                console.error('Erro ao inserir desenho no MySQL:', erro);
                return res.status(500).json({ erro: 'Erro no salvamento do banco' });
            }
            console.log('Obra cadastrada, ID:', resultado.insertId);
            res.status(201).json({ mensagem: 'Obra cadastrada com sucesso!', id: resultado.insertId });
        });
    });
});






app.listen(3000, () => console.log('Servidor rodando em http://localhost:3000/Index.html'));

