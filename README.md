# A Tiny Bit Older · Karaokê

Site do karaokê de aniversário da Gabi — 12/12 · 19h · AliStrike.

- **Músicas:** busca no catálogo do karaokê (cantor ou música) mostrando o código para digitar na máquina. Só músicas em português e inglês.
- **Deu Dueto!:** sorteio de duplas entre os convidados, com troca de uma pessoa sem refazer o sorteio, trio quando o número é ímpar e histórico.

## Arquivos

| Arquivo | O que é |
|---|---|
| `index.html` | O site pronto (arquivo único, com músicas e imagem embutidas). É este que vai para o ar. |
| `app.html` | Modelo do site (visual e código), sem os dados. |
| `build.ps1` | Junta `app.html` + `musicas.csv` + `img/gato-microfone.png` e gera o `index.html`. |
| `musicas.csv` | Catálogo filtrado (português e inglês), com a seção nacional/internacional. |
| `musicas-completo.csv` | Catálogo original completo extraído do PDF. |
| `musicas-removidas.csv` | Músicas retiradas por estarem em outros idiomas. |
| `img/` | Convite e ilustrações do gatinho. |

## Atualizar o site

Depois de mudar `app.html` ou `musicas.csv`:

```powershell
powershell -ExecutionPolicy Bypass -File build.ps1
```
