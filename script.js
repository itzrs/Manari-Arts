const form = document.getElementById('meuFormulario');

if (form) {
    form.addEventListener('submit', function(evento){
        evento.preventDefault();

        const tituloD = document.getElementById('titulo').value;
        const imagemD = document.getElementById('imagem').value;
        const categoriaD = document.getElementById('categoria').value
        const descricaoD = document.getElementById('descricao').value;
        const materiaisD = document.getElementById('materiais').value;
        const idArtista = localStorage.getItem('idArtistaLogado'); 

        const novoDesenho = {
            titulo: tituloD,
            imagem: imagemD,
            categoria: categoriaD,
            descricao: descricaoD,
            MaterialUsado: materiaisD,
            Artista_idArtista: idArtista
        };

        fetch('/api/lista', {
            method: 'POST',
            headers: {
                "Content-Type": 'application/json'
            },
            body: JSON.stringify(novoDesenho)
        })
        .then((res) => res.json())
        .then((resposta) => {
            if (resposta.erro) {
                alert("Erro ao publicar: " + resposta.erro);
                return;
            }
            alert("Arte enviada com sucesso! <3");
            form.reset();
            window.location.href = 'Index.html'; 
        })
        .catch((err) => console.error("Erro ao enviar:", err));
    });
}

