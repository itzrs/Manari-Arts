class Arte {
    constructor (titulo,descricao,imagem, MaterialUsado) {
        this.titulo = titulo;
        this.descricao = descricao;
        this.url = imagem;
        this.MaterialUsado = MaterialUsado;
    }

}
 const container = document.querySelector('.todosCards');

 fetch('/api/lista')
    .then((data)=> data.jsonm())
    .then((json)=> {
        json.forEach(Desenho => {
            container.innerHTML += `
            <div class = "card">
            <div class = "texto">
                h3 id="titulo">${desenho.titulo}</h3>
                <p>${desenho.descricao}</p>
            </div>
            <div class = "img">
                <img src="${desenho.imagem}" alt${desenho.MaterialUsado}">
            </div>
        </div>
            `;       
        });
    })
   


