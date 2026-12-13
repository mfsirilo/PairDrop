<div align="center">
  <img src="public/images/android-chrome-512x512.png" alt="Logo" width="150" height="150">

  # SecDrop

  <p>
    Compartilhamento de arquivos entre aparelhos, direto no navegador,<br>
    <strong>com criptografia de ponta a ponta mesmo quando o envio passa pelo servidor.</strong>
    <br><br>
    Fork do <a href="https://github.com/schlagmichdoch/PairDrop">PairDrop</a>, de schlagmichdoch.
  </p>
</div>

## O que é

O SecDrop manda arquivos e textos entre celulares, computadores e tablets pelo navegador, sem instalar nada
e sem cadastro. Aparelhos na mesma rede se enxergam sozinhos; em redes diferentes, basta parear com um código.

Ele mantém tudo o que o PairDrop faz e muda um ponto: **o caminho pelo servidor**.

| Como o arquivo viaja | PairDrop original | SecDrop |
|---|---|---|
| Direto entre os aparelhos (WebRTC) | Cifrado de ponta a ponta | Cifrado de ponta a ponta (igual) |
| Pelo servidor, quando a conexão direta falha (`WS_FALLBACK`) | **Texto claro**: o servidor vê conteúdo, nomes e mensagens | **Cifrado de ponta a ponta**: o servidor só repassa dados embaralhados |

Detalhes técnicos da criptografia: [docs/ws-e2e.md](docs/ws-e2e.md).

## Como conferir a segurança

Na janela de transferência, passe o mouse (ou toque) sobre o nome do outro aparelho: aparece o
**código de conexão** de 16 dígitos. Se for igual nos dois aparelhos, ninguém está no meio da conversa.

## Hospedar

Não há imagem pronta publicada: o SecDrop é construído a partir deste código.

```shell
git clone https://github.com/mfsirilo/PairDrop.git secdrop
cd secdrop
docker compose up -d --build
```

O `docker-compose.yml` já vem com `WS_FALLBACK=true`. Publique atrás de um proxy com **HTTPS** e
**suporte a WebSocket** (a criptografia do navegador só funciona em conexão segura). As demais opções
(TURN, limite de requisições, etc.) estão em [docs/host-your-own.md](docs/host-your-own.md).

Atualizar:

```shell
git pull && docker compose up -d --build
```

## Linha de comando

A pasta [secdrop-cli](secdrop-cli) envia arquivos e textos pelo terminal ou pelo menu de contexto.
Instruções em [docs/how-to.md](docs/how-to.md).

## Desenvolvimento

```shell
npm ci
npm test          # testes da criptografia
npm start         # servidor em http://localhost:3000
```

## Créditos e licença

O SecDrop é um fork do [PairDrop](https://github.com/schlagmichdoch/PairDrop) (por
[schlagmichdoch](https://github.com/schlagmichdoch)), que por sua vez é baseado no
[Snapdrop](https://github.com/RobinLinus/snapdrop). O README original está em
[docs/README-pairdrop.md](docs/README-pairdrop.md).

Distribuído sob a licença [GPL-3.0](LICENSE), a mesma do projeto original.
