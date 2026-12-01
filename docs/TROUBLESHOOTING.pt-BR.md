# Solução de Problemas — ThalesHUD

🌐 Idiomas: [English](TROUBLESHOOTING.md) | [Português](TROUBLESHOOTING.pt-BR.md)

Este documento reúne problemas comuns que podem ocorrer durante a instalação, configuração ou utilização do **ThalesHUD v1.0.0**.

Consulte também:

- [Instalação](INSTALLATION.pt-BR.md)
- [Configuração](CONFIGURATION.pt-BR.md)
- [Barra de tarefas](TASKBAR.pt-BR.md)

---

# 1. ThalesHUD não aparece no Rainmeter

Confirme se a pasta do projeto está dentro do diretório de skins do Rainmeter.

Estrutura esperada:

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

# 2. O texto está diferente

O ThalesHUD utiliza:

```text
Rajdhani
```

Confirme que a fonte está instalada no Windows.

Depois de instalá-la:

1. feche o Rainmeter;
2. abra o Rainmeter novamente;
3. atualize as skins.

Uma fonte alternativa pode alterar dimensões, espaçamento e alinhamento.

---

# 3. Settings.inc não existe

Isso é esperado em uma nova instalação.

O arquivo:

```text
@Resources\Settings.inc
```

não é versionado pelo Git propositalmente.

Copie:

```text
@Resources\Settings.example.inc
```

e renomeie a cópia para:

```text
Settings.inc
```

Depois configure os valores para o seu computador.

---

# 4. Weather não mostra minha localização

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

# 5. Weather não mostra a temperatura

Verifique se:

- a latitude está correta;
- a longitude está correta;
- existe conexão com a internet;
- `Settings.inc` existe.

O módulo Weather utiliza Open-Meteo e não precisa de uma chave de API.

Se o serviço estiver temporariamente indisponível, tente atualizar a skin novamente mais tarde.

---

# 6. System mostra valores zerados ou vazios

O módulo System depende dos valores fornecidos pelo HWiNFO.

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

## Os valores funcionam depois de abrir o HWiNFO manualmente

Se os valores do System funcionarem após abrir o HWiNFO manualmente, mas permanecerem vazios depois de reiniciar ou entrar no Windows, o problema provavelmente está na inicialização automática do HWiNFO.

Em:

```text
HWiNFO → Configurações → Geral / Interface do usuário
```

habilite:

- **Mostrar Sensores na inicialização**
- **Inicialização automática**
- **Minimizar Sensores na inicialização**

Depois de habilitar **Inicialização automática**, o HWiNFO deverá criar uma Tarefa Agendada do Windows chamada:

```text
HWiNFO
```

Na configuração testada com o ThalesHUD, essa tarefa utiliza:

```text
MSFT_TaskLogonTrigger
Delay: PT5S
```

Isso significa que o HWiNFO é iniciado automaticamente cinco segundos após o logon do Windows.

### Por que o HWiNFO não aparece nos Aplicativos de inicialização?

O HWiNFO pode não aparecer em:

```text
Gerenciador de Tarefas → Aplicativos de inicialização
```

Isso é esperado quando o HWiNFO utiliza o Agendador de Tarefas do Windows para realizar a inicialização automática.

A ausência do HWiNFO na lista de aplicativos de inicialização não significa necessariamente que a inicialização automática esteja desabilitada.

### Verificar a tarefa agendada

Abra o PowerShell e execute:

```powershell
Get-ScheduledTask |
    Where-Object {
        $_.TaskName -match "HWiNFO" -or
        $_.TaskPath -match "HWiNFO"
    } |
    Select-Object TaskName, TaskPath, State
```

Uma configuração funcional pode retornar:

```text
TaskName TaskPath State
-------- -------- -----
HWiNFO   \        Ready
```

`Ready` significa que a tarefa está habilitada e aguardando seu gatilho.

Para verificar o gatilho:

```powershell
Get-ScheduledTask -TaskName "HWiNFO" |
    Select-Object -ExpandProperty Triggers |
    Select-Object `
        @{Name="Type";Expression={$_.CimClass.CimClassName}},
        Enabled,
        Delay,
        UserId
```

Na configuração testada com o ThalesHUD, o resultado esperado inclui:

```text
Type                  Enabled Delay
----                  ------- -----
MSFT_TaskLogonTrigger True    PT5S
```

`PT5S` representa um atraso de cinco segundos.

### Testar a tarefa sem reiniciar o Windows

Você pode iniciar manualmente a tarefa agendada com:

```powershell
Start-ScheduledTask -TaskName "HWiNFO"
```

Depois atualize:

```text
System\System.ini
```

Se os valores do System aparecerem, a integração com o HWiNFO está funcionando.

O problema restante estará relacionado à inicialização automática.

---

# 7. Valores da CPU ou GPU estão incorretos

Isso normalmente significa que um índice aponta para o sensor errado.

Verifique quais valores estão sendo publicados como:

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

Não copie cegamente os índices de sensores de outro computador.

---

# 8. Temperatura aparece no lugar do uso da CPU/GPU

Isso também indica um índice incorreto.

Por exemplo, se:

```text
ValueRaw1
```

contiver uma temperatura, mas sua configuração disser:

```ini
HWiNFOCPUUsageIndex=1
```

o HUD exibirá o valor errado.

Corrija a associação em `Settings.inc`.

---

# 9. Informações do Spotify não aparecem

O módulo Audio depende do WebNowPlaying.

Confirme se:

1. WebNowPlaying está instalado;
2. a integração de mídia está funcionando;
3. existe alguma mídia sendo reproduzida;
4. `Audio.ini` está carregado.

Depois atualize:

```text
Audio\Audio.ini
```

---

# 10. Outra mídia aparece no lugar do Spotify

O WebNowPlaying pode detectar outra fonte de mídia ativa.

Exemplos:

- YouTube;
- Twitch;
- mídia do navegador;
- outro player de mídia.

Pause ou feche as outras fontes de mídia e teste novamente.

A versão atual também contém lógica em:

```text
@Resources\Scripts\SpotifyPlayer.lua
```

para auxiliar no comportamento do módulo.

---

# 11. Play/Pause funciona, mas música ou artista não aparecem

Isso pode indicar que os comandos de mídia estão chegando ao Windows, mas os metadados do WebNowPlaying não estão disponíveis.

Verifique a instalação e integração do WebNowPlaying.

Depois reinicie:

```text
Spotify
Rainmeter
```

e teste novamente.

---

# 12. Mission mostra #MISSIONNAME#

Se aparecerem valores como:

```text
#MISSIONNAME#
#Goal1#
#Goal2#
```

o Rainmeter não conseguiu carregar corretamente as variáveis do módulo.

Confirme se este arquivo existe:

```text
@Resources\Data\Mission.inc
```

e contém:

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

Não modifique:

```text
Mission.ini
```

quando quiser apenas alterar suas tarefas.

Os dados do Mission ficam armazenados em:

```text
@Resources\Data\Mission.inc
```

Use o editor integrado clicando em:

```text
MISSION // 01
```

ou edite apenas o arquivo de dados.

---

# 14. Ao clicar em MISSION // 01 uma janela do terminal aparece rapidamente

O editor utiliza PowerShell para abrir o arquivo de dados do Mission.

Uma janela do terminal pode aparecer brevemente enquanto o script é executado.

O comportamento esperado é que o Bloco de Notas seja aberto em seguida.

Se isso não acontecer, confirme que este arquivo existe:

```text
@Resources\Scripts\EditMission.ps1
```

---

# 15. Editei o Mission, mas nada mudou

Depois de editar:

1. salve o arquivo;
2. feche o Bloco de Notas.

O módulo deverá atualizar os dados.

Se isso não acontecer, atualize manualmente a skin através do Rainmeter.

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

A próxima tarefa da fila automaticamente se torna a missão ativa.

---

# 17. Quero concluir uma missão fora da ordem

Clique diretamente no item desejado dentro da fila de Goals do módulo Mission.

Somente aquele item será removido.

Os itens abaixo dele sobem automaticamente.

A missão ACTIVE permanece inalterada.

---

# 18. Mission não possui uma tarefa ativa

Isso pode acontecer depois que toda a fila for concluída.

Clique em:

```text
MISSION // 01
```

e adicione novas tarefas.

---

# 19. Goals mostra valores incorretos

Verifique:

```text
@Resources\Data\Goals.inc
```

A versão atual utiliza as categorias:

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

Isso é esperado.

Clicar em um Goal marca o objetivo como concluído.

Os objetivos restantes são reorganizados automaticamente.

---

# 21. Quero apenas editar os Goals

Clique em:

```text
GOALS // 01
```

O arquivo de dados será aberto para edição.

Salve e feche depois de fazer suas alterações.

---

# 22. A barra de tarefas voltou ao normal

Verifique se:

1. Windhawk está sendo executado;
2. Windows 11 Taskbar Styler está habilitado;
3. o tema selecionado é `DockLike`;
4. os Control Styles continuam configurados.

Consulte:

[TASKBAR.pt-BR.md](TASKBAR.pt-BR.md)

---

# 23. DockLike não está igual ao print

Selecionar apenas `DockLike` não reproduz o visual do ThalesHUD.

A configuração de referência utiliza:

```text
Tema: DockLike
Style Constants: 4
Control Styles: 2
```

O jeito mais fácil de aplicar é importar:

```text
windhawk\windows-11-taskbar-styler.reg
```

Detalhes em [TASKBAR.pt-BR.md](TASKBAR.pt-BR.md).

---

# 24. Barra de tarefas ficou errada após atualização do Windows

O Windows 11 Taskbar Styler modifica elementos internos da interface do Windows.

Atualizações do Windows podem alterar esses elementos.

Tente:

1. atualizar o Windhawk;
2. atualizar o Windows 11 Taskbar Styler;
3. reiniciar o Windows Explorer;
4. verificar os Control Styles.

Se necessário, desative temporariamente o mod.

---

# 25. Barra de tarefas ficou inutilizável

Você não precisa reinstalar o Windows.

Abra o Windhawk e desative:

```text
Windows 11 Taskbar Styler
```

A barra deverá voltar ao comportamento padrão do Windows.

Corrija a configuração antes de habilitar o mod novamente.

---

# 26. O dock não está centralizado

Confirme que o tema selecionado é `DockLike`.

O tema DockLike centraliza o dock sozinho. Não adicione estilos estruturais (`ColumnDefinitions`, `Grid.Column`, `Margin` ou `Width` em `Taskbar.TaskbarFrame`): no Taskbar Styler 1.11 ou mais novo eles escondem a bandeja do sistema.

A distância entre o dock e a bandeja é controlada pela constante:

```text
TrayGap=6
```

---

# 27. Os containers não parecem flutuantes

Confirme as constantes:

```text
DockTopGap=1
DockBottomGap=4
```

O espaço de quatro pixels embaixo cria a separação visual entre o dock e a borda da tela.

---

# 28. A borda está muito clara

A configuração de referência utiliza:

```text
BorderThickness=1
BorderBrush=#40FFFFFF
```

Evite branco totalmente opaco se quiser reproduzir a aparência original.

---

# 29. O fundo do dock está muito escuro

A configuração de referência usa a constante:

```text
DockBackground=<SolidColorBrush Color="#CC111111" />
```

O prefixo `CC` é a transparência. Diminua (por exemplo `99`) para um fundo mais claro.

---

# 30. Os indicadores dos aplicativos estão muito grandes

Verifique o Target:

```text
Taskbar.TaskListLabeledButtonPanel@RunningIndicatorStates > Rectangle#RunningIndicator
```

e os estilos:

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

# 31. A bandeja do sistema sumiu (sem ^, Wi-Fi, volume e relógio)

No Windows 11 Taskbar Styler 1.11 ou mais novo, o tema DockLike coloca a bandeja dentro do frame da taskbar.

Control Styles que mudam `Margin`, `Padding`, `Width`, `Background`, `Grid.Column` ou `ColumnDefinitions` do frame da taskbar ou da bandeja fazem a bandeja inteira sumir. A configuração da v1.0.0 tinha vários desses.

Para corrigir:

1. desative o Windows 11 Taskbar Styler no Windhawk;
2. importe `windhawk\windows-11-taskbar-styler.reg`;
3. ative o mod de novo.

Se a bandeja continuar sumida, importe `windhawk\recuperacao-docklike-puro.reg` do mesmo jeito.

Para confirmar a causa, desative o mod: se a bandeja voltar, o problema está na configuração do Styler.

O indicador de idioma é controlado pelo **Taskbar tray system icon tweaks** (`windhawk\taskbar-tray-system-icon-tweaks.reg`).

---

# 32. O wallpaper está cortado

O wallpaper original utiliza:

```text
1920 × 1080
16:9
```

O Windows pode recortá-lo em outra resolução ou proporção.

Experimente outra opção de ajuste do plano de fundo do Windows ou utilize um wallpaper desenvolvido para a resolução do seu monitor.

---

# 33. Os módulos estão em posições diferentes

As posições das skins do Rainmeter podem depender de:

- resolução;
- escala de exibição do Windows;
- monitor;
- quantidade de monitores;
- organização dos monitores.

O layout de referência foi criado em:

```text
1920 × 1080
```

Reposicione os módulos conforme necessário.

---

# 34. Reinstalei o Windows

O ThalesHUD foi estruturado especificamente para facilitar esse cenário.

Siga:

[INSTALLATION.pt-BR.md](INSTALLATION.pt-BR.md)

Ordem recomendada de recuperação:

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
Inicialização automática do HWiNFO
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

# 35. Settings.inc não existe depois de clonar do GitHub

Isso é esperado.

`Settings.inc` é propositalmente excluído do Git.

Crie novamente a partir de:

```text
Settings.example.inc
```

Isso impede que configurações específicas de uma máquina sejam distribuídas junto com o projeto.

---

# 36. Alterei alguma coisa e quero desfazer

Se o projeto estiver sob controle de versão do Git, execute primeiro:

```powershell
git status
```

Antes de descartar qualquer alteração, verifique exatamente quais arquivos foram modificados.

Evite excluir ou sobrescrever arquivos antes de entender o que será perdido.

---

# 37. HWiNFO não aparece nos Aplicativos de inicialização

Isso pode ser normal.

Quando **Inicialização automática** está habilitada, o HWiNFO pode utilizar uma Tarefa Agendada do Windows em vez do mecanismo tradicional de Aplicativos de inicialização.

Verifique a existência da tarefa com:

```powershell
Get-ScheduledTask |
    Where-Object {
        $_.TaskName -match "HWiNFO" -or
        $_.TaskPath -match "HWiNFO"
    } |
    Select-Object TaskName, TaskPath, State
```

Se a tarefa `HWiNFO` existir e seu estado for:

```text
Ready
```

a tarefa está habilitada e aguardando seu gatilho.

Você pode verificar o gatilho com:

```powershell
Get-ScheduledTask -TaskName "HWiNFO" |
    Select-Object -ExpandProperty Triggers |
    Select-Object `
        @{Name="Type";Expression={$_.CimClass.CimClassName}},
        Enabled,
        Delay,
        UserId
```

A configuração testada com o ThalesHUD utiliza:

```text
MSFT_TaskLogonTrigger
Delay: PT5S
```

---

# 38. HWiNFO inicia, mas os valores do System ainda não aparecem

Aguarde alguns segundos após entrar no Windows.

A tarefa agendada do HWiNFO testada utiliza um atraso de cinco segundos na inicialização.

Se os valores ainda não aparecerem:

1. confirme que o HWiNFO está sendo executado;
2. confirme que os sensores estão ativos;
3. atualize `System\System.ini`;
4. verifique os índices dos sensores em `Settings.inc`;
5. confirme que os valores esperados existem em `Software\HWiNFO64\VSB`.

Se atualizar manualmente `System.ini` resolver o problema, é possível que o Rainmeter tenha sido carregado antes que o HWiNFO terminasse de publicar os dados dos sensores.

---

# 39. Ainda não funciona

Antes de abrir uma issue, reúna:

```text
Versão do Windows
Versão do Rainmeter
Versão do HWiNFO
Versão do Windhawk
Versão do Windows 11 Taskbar Styler
Módulo afetado
Descrição do problema
Screenshot
```

Informe também se o problema acontece:

```text
sempre
após a inicialização
após uma atualização do Windows
após uma atualização do Rainmeter
após alterar alguma configuração
```

Isso facilita bastante o diagnóstico.

---

# 40. Segurança

Nunca publique em uma issue:

- senhas;
- tokens;
- credenciais;
- informações privadas;
- arquivos contendo segredos.

Antes de compartilhar `Settings.inc`, revise seu conteúdo.

Na maioria dos casos, não será necessário compartilhar esse arquivo.

---

# 41. Documentação relacionada

Instalação:

[INSTALLATION.pt-BR.md](INSTALLATION.pt-BR.md)

Configuração:

[CONFIGURATION.pt-BR.md](CONFIGURATION.pt-BR.md)

Barra de tarefas:

[TASKBAR.pt-BR.md](TASKBAR.pt-BR.md)

Página principal:

[README](../README.pt-BR.md)

---

## ThalesHUD v1.0.0

Se quebrou, provavelmente você não precisa reinstalar o Windows. :)