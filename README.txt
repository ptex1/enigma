ENIGMA LOCK - Projeto Godot v4

Novidades da v4:
- fundos das 5 salas usando as imagens regeneradas
- objetos com sprites dedicados
- personagem com sprite animado (4 direções, 3 frames por direção)
- colisão física nos objetos principais
- colisão nas bordas da sala para impedir que o jogador saia da tela

Como abrir:
1. Extraia o .zip em uma pasta.
2. No Godot 4.6.x, importe a pasta do projeto.
3. Abra res://scenes/Main.tscn se necessário.
4. Rode com F5.

Controles:
- WASD / Setas: mover
- E / Espaço: interagir
- Enter: confirmar diálogo
- Esc: fechar terminal


Novidades da v5:
- tamanhos do personagem ajustados
- áreas pretas externas removidas dos fundos
- colisões das bordas mais justas
- colisões dos objetos recalibradas
- posições iniciais revistas para não nascer sobre terminais


Novidades da v6:
- resolução base alterada para 1920x1080
- área jogável na tela aumentada
- limites de colisão ajustados para manter o jogador apenas no chão
- estátuas da sala 4 diferenciadas por orientação visual: A voltada para a porta; B, C e D em outras direções


Novidades da v7:
- proporções reajustadas entre personagem, objetos e sala
- objetos reposicionados para evitar colisão visual com paredes
- estátuas da sala 4 recolocadas em pé e reposicionadas
- escalas visuais aumentadas sem alterar o tamanho da sala
- lógica de colisão/limite da v6 preservada como base

Novidades da v8:
- personagem aumentado de forma significativa, sem mudar o tamanho da sala;
- objetos aumentados globalmente em 45%;
- colisões de objetos recalibradas após o aumento;
- colisão do personagem recalibrada;
- mantidos os valores personalizados de colisão das salas em _get_walk_rect().


Novidades da v9:
- tela de fim de jogo em estilo coerente com a arte do projeto
- ao concluir a última sala, aparece 'VOCÊ ESCAPOU'
- 5 segundos depois mostra: 'feito por: Maico da Silva Corrêa e Pedro Teixeira Ávila'
- 5 segundos depois o jogo é encerrado automaticamente
