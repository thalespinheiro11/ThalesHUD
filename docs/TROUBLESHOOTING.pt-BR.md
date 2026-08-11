# Solução de Problemas — ThalesHUD

🌐 Idiomas: [English](TROUBLESHOOTING.md) | [Português](TROUBLESHOOTING.pt-BR.md)

Este documento reúne problemas comuns que podem ocorrer durante a instalação, configuração ou utilização do **ThalesHUD v1.0.0**.

Antes de continuar, consulte também:

- [Instalação](INSTALLATION.pt-BR.md)
- [Configuração](CONFIGURATION.pt-BR.md)
- [Taskbar](TASKBAR.pt-BR.md)

---

# 1. O ThalesHUD não aparece no Rainmeter

Confirme se a pasta está dentro da pasta de skins do Rainmeter.

A estrutura esperada é:

```text
Rainmeter
└── Skins
    └── ThalesHUD
        ├── @Resources
        ├── Audio
        ├── Celestial
        ├── Clock
        ├── Goals
        ├── Mission
        ├── Orbit
        ├── System
        └── Weather
```

Depois:

1. abra o Rainmeter;
2. clique em **Atualizar tudo**;
3. procure por `ThalesHUD`.

Se ainda não aparecer, reinicie o Rainmeter.

---

# 2. Os textos estão com aparência diferente

O ThalesHUD utiliza a fonte:

```text
Rajdhani
```

Confirme se ela está instalada no Windows.

Depois de instalar a fonte:

1. feche o Rainmeter;
2. abra novamente;
3. atualize as skins.

Uma fonte substituta pode alterar tamanhos, espaçamentos e alinhamentos.

---

# 3. Settings.inc não existe

Isso é normal em uma instalação nova.

O arquivo:

```text
@Resources\Settings.inc
```

não é versionado pelo Git.

Copie:

```text
@Resources\Settings.example.inc
```

e renomeie a cópia para:

```text
Settings.inc
```

Depois configure os valores da sua máquina.

---

# 4. Weather não mostra minha cidade

Abra:

```text
@Resources\Settings.inc
```

Confirme:

```ini
LocationName=
LocationRegion=
Latitude=
Longitude=
```

Exemplo:

```ini
LocationName=CURITIBA
LocationRegion=PR

Latitude=-25.4284
Longitude=-49.2733
```

Depois atualize:

```text
Weather\Weather.ini
```

---

# 5. Weather não mostra temperatura

Verifique primeiro se:

- latitude está correta;
- longitude está correta;
- existe conexão com a internet;
- `Settings.inc` existe.

O módulo Weather utiliza Open-Meteo e não exige API key.

Se o serviço estiver temporariamente indisponível, tente atualizar a skin novamente mais tarde.

---

# 6. System mostra valores zerados

O módulo System depende dos valores disponibilizados pelo HWiNFO.

Confirme se:

1. HWiNFO está instalado;
2. os sensores necessários estão disponíveis;
3. os valores estão sendo publicados;
4. os índices em `Settings.inc` estão corretos.

Exemplo:

```ini
HWiNFORAMIndex=0
HWiNFOCPUUsageIndex=1
HWiNFOCPUTempIndex=2
HWiNFOGPUTempIndex=3
HWiNFOGPUUsageIndex=4
```

Esses índices podem variar entre computadores.

---

# 7. CPU e GPU mostram valores errados

Isso normalmente significa que o índice aponta para outro sensor.

Confirme quais valores estão sendo publicados como:

```text
ValueRaw0
ValueRaw1
ValueRaw2
...
```

Depois associe cada sensor ao índice correspondente em:

```text
Settings.inc
```

Não copie cegamente os índices de outro computador.

---

# 8. Temperatura aparece no lugar do uso da CPU/GPU

Esse comportamento também indica índices incorretos.

Exemplo:

Se:

```text
ValueRaw1
```

contiver temperatura, mas estiver configurado como:

```ini
HWiNFOCPUUsageIndex=1
```

o HUD exibirá o valor errado.

Corrija a associação em `Settings.inc`.

---

# 9. Spotify não aparece

O módulo Audio depende do WebNowPlaying.

Confirme:

1. WebNowPlaying está instalado;
2. sua integração de mídia está funcionando;
3. existe uma música em reprodução;
4. `Audio.ini` está carregado.

Depois atualize:

```text
Audio\Audio.ini
```

---

# 10. Outra mídia aparece no lugar do Spotify

WebNowPlaying pode detectar outra fonte de mídia ativa.

Exemplos:

- YouTube;
- Twitch;
- navegador;
- outro player.

Feche ou pause outras fontes de mídia e teste novamente.

A versão atual também possui lógica em:

```text
@Resources\Scripts\SpotifyPlayer.lua
```

para auxiliar o comportamento do módulo.

---

# 11. Play/Pause funciona, mas música ou artista não aparecem

Isso pode indicar que os comandos de mídia estão chegando ao Windows, mas os dados do WebNowPlaying não estão disponíveis corretamente.

Confirme a instalação e integração do WebNowPlaying.

Depois reinicie:

```text
Spotify
Rainmeter
```

e teste novamente.

---

# 12. Mission mostra #MISSIONNAME#

Se aparecer algo como:

```text
#MISSIONNAME#
#Goal1#
#Goal2#
```

o Rainmeter não conseguiu obter corretamente as variáveis do módulo.

Confirme se existe:

```text
@Resources\Data\Mission.inc
```

e se o arquivo possui:

```ini
[Variables]
```

seguido pelas variáveis necessárias.

Depois atualize:

```text
Mission\Mission.ini
```

---

# 13. Mission perdeu a formatação depois de editar

Evite alterar a estrutura do:

```text
Mission.ini
```

para modificar suas tarefas.

Os dados pessoais das missões ficam em:

```text
@Resources\Data\Mission.inc
```

Use o editor integrado clicando em:

```text
MISSION // 01
```

ou edite apenas o arquivo de dados.

---

# 14. Cliquei em MISSION // 01 e uma janela apareceu rapidamente

O editor utiliza PowerShell para abrir o arquivo de dados.

Uma janela do terminal pode aparecer rapidamente durante a execução.

O comportamento esperado é que o Bloco de Notas seja aberto para edição.

Se isso não acontecer, confirme se existe:

```text
@Resources\Scripts\EditMission.ps1
```

---

# 15. Editei Mission mas nada mudou

Depois de editar:

1. salve o arquivo;
2. feche o Bloco de Notas.

O módulo deverá atualizar os dados.

Caso não atualize, faça manualmente:

```text
Rainmeter → Atualizar skin
```

---

# 16. Cliquei na missão ACTIVE e ela desapareceu

Esse é o comportamento esperado.

Quando a missão ativa é concluída:

```text
Goal1 → MissionName
Goal2 → Goal1
Goal3 → Goal2
Goal4 → Goal3
Goal5 → Goal4
vazio → Goal5
```

A próxima tarefa da fila se torna automaticamente a missão ativa.

---

# 17. Quero concluir uma missão fora de ordem

Clique diretamente no item desejado dentro de:

```text
GOALS
```

Somente aquele item será removido.

Os itens abaixo serão reorganizados automaticamente.

A missão `ACTIVE` não será alterada.

---

# 18. Mission ficou sem tarefa ativa

Isso pode acontecer quando toda a fila foi concluída.

Clique em:

```text
MISSION // 01
```

e adicione novas tarefas.

---

# 19. Goals mostra valores incorretos

Confirme:

```text
@Resources\Data\Goals.inc
```

As categorias da versão atual são:

```text
PERSONAL
PROJECTS
```

Depois atualize:

```text
Goals\Goals.ini
```

---

# 20. Cliquei em um Goal e ele desapareceu

Esse é o comportamento esperado.

Clicar em um objetivo significa marcá-lo como concluído.

Os objetivos restantes são reorganizados automaticamente.

---

# 21. Quero apenas editar os Goals

Clique no título:

```text
GOALS // 01
```

O arquivo será aberto para edição.

Salve e feche depois de realizar as alterações.

---

# 22. Taskbar voltou ao normal

Confirme se:

1. Windhawk está aberto;
2. Windows 11 Taskbar Styler está habilitado;
3. o tema selecionado é `DockLike`;
4. os Control Styles continuam configurados.

Consulte:

[TASKBAR.pt-BR.md](TASKBAR.pt-BR.md)

---

# 23. DockLike não fica igual ao screenshot

Selecionar apenas:

```text
DockLike
```

não reproduz todos os refinamentos do ThalesHUD.

A configuração de referência utiliza:

```text
Theme: DockLike
Control Styles: 6
```

Os seis Control Styles estão documentados em:

[TASKBAR.pt-BR.md](TASKBAR.pt-BR.md)

---

# 24. Taskbar ficou estranha depois de uma atualização do Windows

O Windows 11 Taskbar Styler modifica elementos internos da interface do Windows.

Atualizações do sistema podem alterar esses elementos.

Tente:

1. atualizar o Windhawk;
2. atualizar o Windows 11 Taskbar Styler;
3. reiniciar o Explorer;
4. conferir os Control Styles.

Se necessário, desative temporariamente o mod.

---

# 25. Taskbar ficou inutilizável

Não é necessário reinstalar o Windows.

Abra o Windhawk e desative:

```text
Windows 11 Taskbar Styler
```

A taskbar deverá retornar ao comportamento padrão.

Depois corrija a configuração antes de reativar o mod.

---

# 26. O dock não está centralizado

Confirme o tema:

```text
DockLike
```

Depois confira os estilos estruturais.

O primeiro utiliza:

```text
ScrollViewer > ScrollContentPresenter > Border > Grid
```

com:

```text
ColumnDefinitions:=<ColumnDefinitionCollection><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="*"/></ColumnDefinitionCollection>
```

Também devem existir:

```text
Taskbar.TaskbarFrame
```

com:

```text
Grid.Column=1
```

e:

```text
SystemTray.SystemTrayFrame
```

com:

```text
Grid.Column=1
```

---

# 27. Os containers não estão flutuando

Confirme:

```text
Margin=0,1,0,4
```

Os quatro pixels inferiores criam o espaço visual entre os containers e a borda da tela.

---

# 28. A borda está muito clara

A configuração de referência utiliza:

```text
BorderThickness=1
BorderBrush=#40FFFFFF
```

Não utilize branco totalmente opaco se quiser reproduzir a aparência original.

---

# 29. O fundo do dock está muito preto

A configuração de referência utiliza:

```text
Background=#CC111111
```

Esse valor possui transparência.

---

# 30. Os indicadores dos aplicativos estão grandes

Confira o target:

```text
Taskbar.TaskListLabeledButtonPanel@RunningIndicatorStates > Rectangle#RunningIndicator
```

e os styles:

```text
Height=2
Width=6
Width@ActiveRunningIndicator=10
Fill=#BFFFFFFF
Fill@ActiveRunningIndicator=#FFFFFFFF
RadiusX=1
RadiusY=1
```

---

# 31. Relógio ou idioma continuam aparecendo

Esses elementos são configurações adicionais da taskbar/Windows e podem variar conforme a versão do sistema.

Eles não interferem no funcionamento dos módulos Rainmeter.

Caso permaneçam visíveis, o ThalesHUD continuará funcionando normalmente.

---

# 32. O wallpaper está cortado

O wallpaper original possui:

```text
1920 × 1080
16:9
```

Em outra resolução ou proporção, o Windows pode recortar a imagem.

Teste as opções de ajuste de plano de fundo do Windows ou utilize um wallpaper preparado para a resolução do seu monitor.

---

# 33. Os módulos estão em posições diferentes

As posições das skins Rainmeter podem depender de:

- resolução;
- escala do Windows;
- monitor;
- quantidade de monitores;
- disposição dos monitores.

A referência original foi criada em:

```text
1920 × 1080
```

Reposicione os módulos conforme necessário.

---

# 34. Formatei o computador

O ThalesHUD foi estruturado justamente para esse cenário.

Siga:

[INSTALLATION.pt-BR.md](INSTALLATION.pt-BR.md)

A ordem recomendada é:

```text
Windows
↓
Dependências
↓
ThalesHUD
↓
Settings.inc
↓
HWiNFO
↓
WebNowPlaying
↓
Rainmeter
↓
Windhawk
↓
Wallpaper
↓
Layout
```

---

# 35. Meu Settings.inc sumiu depois de clonar o GitHub

Isso é esperado.

`Settings.inc` está propositalmente fora do Git.

Crie novamente a partir de:

```text
Settings.example.inc
```

Isso impede que configurações específicas de uma máquina sejam distribuídas junto com o projeto.

---

# 36. Alterei algo e quero voltar atrás

Se o projeto estiver sendo controlado pelo Git, consulte primeiro:

```powershell
git status
```

Antes de descartar qualquer alteração, confira exatamente quais arquivos foram modificados.

Evite apagar ou sobrescrever arquivos sem saber o que será perdido.

---

# 37. Ainda não funciona

Antes de abrir uma issue, reúna:

```text
Versão do Windows
Versão do Rainmeter
Versão do HWiNFO
Versão do Windhawk
Versão do Windows 11 Taskbar Styler
Módulo com problema
Descrição do comportamento
Screenshot
```

Também informe se o problema acontece:

```text
sempre
depois do boot
depois de atualizar o Windows
depois de atualizar o Rainmeter
depois de modificar uma configuração
```

Essas informações tornam o diagnóstico muito mais simples.

---

# 38. Segurança

Nunca publique em uma issue:

- senhas;
- tokens;
- credenciais;
- informações privadas;
- arquivos contendo segredos.

Antes de enviar `Settings.inc`, verifique seu conteúdo.

Na maioria dos casos, não será necessário compartilhar esse arquivo.

---

# 39. Documentação relacionada

Instalação:

[INSTALLATION.pt-BR.md](INSTALLATION.pt-BR.md)

Configuração:

[CONFIGURATION.pt-BR.md](CONFIGURATION.pt-BR.md)

Taskbar:

[TASKBAR.pt-BR.md](TASKBAR.pt-BR.md)

Página principal:

[README em Português](../README.pt-BR.md)

---

## ThalesHUD v1.0.0

Se quebrou, provavelmente dá para consertar sem formatar o Windows. :)