<!DOCTYPE html>
<html>
<head>
  <title>Navegador Googol</title>

  <style>
    body {
      margin: 0;
      background: #111;
      color: #0f0;
      font-family: Arial;
    }

    #topo {
      padding: 10px;
      background: #000;
      display: flex;
      gap: 5px;
    }

    input {
      flex: 1;
      padding: 8px;
      background: #222;
      color: #0f0;
      border: none;
    }

    button {
      padding: 8px;
      background: #0f0;
      border: none;
      cursor: pointer;
    }

    iframe {
      width: 100%;
      height: calc(100vh - 50px);
      border: none;
    }
  </style>
</head>

<body>

<div id="topo">
  <button onclick="voltar()">←</button>
  <button onclick="avancar()">→</button>
  <input id="barra" placeholder="Digite um site ou pesquisa">
  <button onclick="ir()">Ir</button>
</div>

<iframe id="tela"></iframe>

<script>
let historico = [];
let pos = -1;

function formatarURL(texto) {
  if (texto.startsWith("http")) {
    return texto;
  } else if (texto.includes(".")) {
    return "https://" + texto;
  } else {
    return "https://www.google.com/search?q=" + encodeURIComponent(texto);
  }
}

function ir() {
  let texto = document.getElementById("barra").value;
  let url = formatarURL(texto);

  document.getElementById("tela").src = url;

  historico = historico.slice(0, pos + 1);
  historico.push(url);
  pos++;
}

function voltar() {
  if (pos > 0) {
    pos--;
    document.getElementById("tela").src = historico[pos];
  }
}

function avancar() {
  if (pos < historico.length - 1) {
    pos++;
    document.getElementById("tela").src = historico[pos];
  }
}
</script>

</body>
</html>