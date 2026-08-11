# Instalação do ThalesHUD

🌐 Idiomas: [English](INSTALLATION.md) | [Português](INSTALLATION.pt-BR.md)

Este guia explica como instalar o **ThalesHUD** no Windows 11.

O objetivo é permitir que o desktop seja completamente reproduzido mesmo após uma instalação limpa do Windows, sem depender de caminhos, arquivos ou configurações específicas do desenvolvedor.

> O ThalesHUD foi desenvolvido e testado no Windows 11.

---

## 1. Resultado esperado

Após a instalação, seu desktop poderá incluir:

- relógio e data através do Rainmeter;
- monitoramento de CPU, GPU e RAM;
- informações meteorológicas;
- informações astronômicas;
- visualização orbital;
- informações e controles do Spotify;
- fila interativa de Mission;
- módulo interativo de Goals;
- barra de tarefas personalizada do Windows 11;
- dock flutuante centralizado;
- wallpaper desenvolvido para o layout do HUD.

Desktop de referência:

![ThalesHUD Desktop](../assets/screenshots/thaleshud-desktop-v1.png)

---

# 2. Dependências

Antes de instalar o ThalesHUD, prepare:

- Rainmeter;
- fonte Rajdhani;
- HWiNFO;
- WebNowPlaying;
- Windhawk.

O Windows PowerShell também é utilizado pelos módulos Mission e Goals, mas já faz parte do Windows.

---

# 3. Instalar o Rainmeter

Instale a versão estável mais recente do Rainmeter.

Abra o Rainmeter pelo menos uma vez para que o Windows crie os diretórios das skins.

O diretório das skins normalmente fica dentro de Documentos:

```text
Rainmeter\Skins
```

Não assuma um caminho absoluto como:

```text
C:\Users\usuario\Documents\Rainmeter\Skins
```

porque o Windows pode utilizar:

- outro nome de usuário;
- OneDrive;
- `Documents`;
- uma pasta Documentos localizada em outro idioma;
- outro diretório pessoal redirecionado.

---

# 4. Instalar a Rajdhani

O ThalesHUD utiliza:

```text
Rajdhani
```

Instale a família de fontes Rajdhani antes de carregar as skins.

Se o Rainmeter já estiver aberto, é recomendado reiniciá-lo após instalar a fonte.

---

# 5. Baixar o ThalesHUD

Você pode obter o projeto de duas maneiras.

## Opção A — Git

Clone o repositório:

```powershell
git clone https://github.com/thalespinheiro11/ThalesHUD.git
```

## Opção B — ZIP do GitHub

No GitHub:

1. abra o repositório do ThalesHUD;
2. clique em `Code`;
3. escolha `Download ZIP`;
4. extraia o arquivo.

---

# 6. Instalar a skin

Copie a pasta:

```text
ThalesHUD
```

para o diretório de skins do Rainmeter.

A estrutura final deve ficar semelhante a:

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
3. confirme que `ThalesHUD` aparece na lista de skins.

---

# 7. Criar a configuração local

O arquivo:

```text
@Resources\Settings.inc
```

não é incluído no Git.

Isso é proposital.

Ele contém configurações específicas de cada computador.

O projeto fornece:

```text
@Resources\Settings.example.inc
```

Copie esse arquivo e renomeie a cópia para:

```text
Settings.inc
```

A estrutura ficará:

```text
@Resources
├── Data
├── Scripts
├── Settings.example.inc
└── Settings.inc
```

Não é necessário modificar `Settings.example.inc`.

---

# 8. Configurar a localização

Abra:

```text
@Resources\Settings.inc
```

Localize:

```ini
LocationName=YOUR CITY
LocationRegion=YOUR REGION

Latitude=0
Longitude=0

TemperatureUnit=celsius
```

Substitua pelos dados da sua localização.

Exemplo:

```ini
LocationName=CURITIBA
LocationRegion=PR

Latitude=-25.4284
Longitude=-49.2733

TemperatureUnit=celsius
```

As coordenadas são utilizadas pelos módulos que precisam de informações geográficas.

---

# 9. Configurar o Weather

O módulo Weather utiliza o **Open-Meteo**.

Nenhuma chave de API é necessária.

Depois de configurar latitude e longitude em:

```text
Settings.inc
```

carregue:

```text
ThalesHUD\Weather\Weather.ini
```

Se a localização ou temperatura estiver incorreta, consulte:

```text
TROUBLESHOOTING.pt-BR.md
```

---

# 10. Configurar o HWiNFO

O módulo System utiliza dados fornecidos pelo HWiNFO.

Instale e abra o HWiNFO.

O ThalesHUD espera que os valores dos sensores estejam disponíveis através do Registro do Windows.

Os índices são configurados em:

```text
@Resources\Settings.inc
```

Exemplo:

```ini
HWiNFORAMIndex=0
HWiNFOCPUUsageIndex=1
HWiNFOCPUTempIndex=2
HWiNFOGPUTempIndex=3
HWiNFOGPUUsageIndex=4
```

Esses valores são apenas exemplos.

Os índices podem variar entre computadores.

Configure valores equivalentes a:

- uso de RAM;
- uso de CPU;
- temperatura da CPU;
- temperatura da GPU;
- uso da GPU.

Depois carregue:

```text
ThalesHUD\System\System.ini
```

Confirme que os valores estão sendo atualizados corretamente.

A configuração detalhada dos sensores está documentada em:

```text
CONFIGURATION.pt-BR.md
```

### Inicialização automática do HWiNFO

Para que as métricas de CPU, GPU e RAM estejam disponíveis automaticamente após entrar no Windows, configure o HWiNFO para iniciar junto com a sessão.

Em **Configurações → Geral / Interface do usuário**, habilite:

- **Mostrar Sensores na inicialização**
- **Inicialização automática**
- **Minimizar Sensores na inicialização**

Ao habilitar **Inicialização automática**, o HWiNFO cria uma Tarefa Agendada do Windows chamada:

```text
HWiNFO
```

Na configuração testada com o ThalesHUD, essa tarefa utiliza um gatilho de logon com atraso de 5 segundos:

```text
MSFT_TaskLogonTrigger
Delay: PT5S
```

Isso permite que o HWiNFO seja iniciado automaticamente após o login, disponibilize os dados necessários para o módulo System e permaneça minimizado durante o uso normal do Windows.

> O HWiNFO pode não aparecer em **Gerenciador de Tarefas → Aplicativos de inicialização**, pois sua inicialização automática é realizada através do Agendador de Tarefas do Windows.

### Verificando a tarefa agendada

Caso queira confirmar se o HWiNFO registrou corretamente sua inicialização automática, abra o PowerShell e execute:

```powershell
Get-ScheduledTask |
    Where-Object {
        $_.TaskName -match "HWiNFO" -or
        $_.TaskPath -match "HWiNFO"
    } |
    Select-Object TaskName, TaskPath, State
```

Uma configuração válida pode retornar:

```text
TaskName TaskPath State
-------- -------- -----
HWiNFO   \        Ready
```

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

O valor:

```text
PT5S
```

representa um atraso de cinco segundos.

---

# 11. Configurar o WebNowPlaying

O módulo Audio utiliza:

```text
WebNowPlaying
```

para receber informações de mídia.

Instale o WebNowPlaying conforme as instruções do projeto.

Dependendo da forma como o Spotify é utilizado, também pode ser necessária a integração correspondente com navegador/player.

Depois carregue:

```text
ThalesHUD\Audio\Audio.ini
```

O módulo deverá exibir:

- música;
- artista;
- progresso;
- tempo decorrido;
- duração total;
- estado da reprodução;
- volume.

Os controles também devem funcionar:

- anterior;
- reproduzir / pausar;
- próxima.

Se uma mídia do navegador aparecer no lugar do Spotify, consulte:

```text
TROUBLESHOOTING.pt-BR.md
```

---

# 12. Configurar o dispositivo de áudio

Abra:

```text
@Resources\Settings.inc
```

Localize:

```ini
AudioDeviceName=YOUR AUDIO DEVICE
```

Substitua pelo nome do dispositivo exibido pelo Windows.

Exemplo:

```ini
AudioDeviceName=MEU HEADSET
```

Não coloque nomes pessoais de dispositivos diretamente nos arquivos `.ini` dos módulos.

---

# 13. Mission

Carregue:

```text
ThalesHUD\Mission\Mission.ini
```

Os dados do Mission ficam armazenados em:

```text
@Resources\Data\Mission.inc
```

Estrutura:

```ini
[Variables]

MissionName=CONFIGURAR THALESHUD

Goal1=PERSONALIZAR SYSTEM
Goal2=CONFIGURAR WEATHER
Goal3=CONFIGURAR SPOTIFY
Goal4=ESCOLHER WALLPAPER
Goal5=
```

## Interações

Clique na missão ativa para concluí-la.

Quando ela for concluída:

```text
Goal1
```

é automaticamente promovido para:

```text
MissionName
```

Os demais itens sobem e o último espaço fica vazio.

Você também pode clicar individualmente em qualquer item da fila para concluir apenas aquela tarefa.

Para editar manualmente a fila, clique em:

```text
MISSION // 01
```

O arquivo de dados será aberto no Bloco de Notas.

Salve e feche o editor para aplicar as alterações.

---

# 14. Goals

Carregue:

```text
ThalesHUD\Goals\Goals.ini
```

Os dados ficam armazenados em:

```text
@Resources\Data\Goals.inc
```

As categorias disponíveis são:

```text
PERSONAL
PROJECTS
```

Clique em um item para marcá-lo como concluído e removê-lo.

Para editar a lista, clique em:

```text
GOALS // 01
```

Edite o arquivo no Bloco de Notas, salve e feche.

---

# 15. Carregar os módulos

Carregue as seguintes skins do Rainmeter:

```text
ThalesHUD\Clock\Clock.ini
ThalesHUD\System\System.ini
ThalesHUD\Weather\Weather.ini
ThalesHUD\Celestial\Celestial.ini
ThalesHUD\Orbit\Orbit.ini
ThalesHUD\Audio\Audio.ini
ThalesHUD\Mission\Mission.ini
ThalesHUD\Goals\Goals.ini
```

Posicione os módulos como desejar.

O layout original posiciona informações de sistema/mundo no lado esquerdo e módulos pessoais/interativos no lado direito.

O centro permanece livre para o wallpaper e para a área de trabalho.

---

# 16. Instalar o wallpaper

O wallpaper oficial da v1 está incluído em:

```text
assets\wallpapers\thaleshud-cosmic-01.png
```

Resolução:

```text
1920 × 1080
16:9
```

Ele foi desenvolvido com áreas laterais menos detalhadas para melhorar a legibilidade do HUD.

O uso desse wallpaper é opcional.

Ao escolher outro, wallpapers com menos detalhes nas laterais geralmente funcionam melhor com o layout original.

---

# 17. Instalar o Windhawk

Instale o Windhawk.

O Windhawk é necessário apenas para a personalização da barra de tarefas.

O Rainmeter e os módulos do ThalesHUD continuarão funcionando sem ele.

No Windhawk, instale:

```text
Windows 11 Taskbar Styler
```

A barra de tarefas original do ThalesHUD utiliza como base o tema DockLike.

---

# 18. Configurar a barra de tarefas

A configuração da barra possui vários ajustes específicos e está documentada separadamente.

Consulte:

```text
TASKBAR.pt-BR.md
```

Esse documento explica como reproduzir:

- dock flutuante;
- container dos aplicativos;
- container da bandeja do sistema;
- Wi-Fi;
- volume;
- relógio/data ocultos;
- indicador de idioma oculto;
- indicadores compactos de aplicativos em execução;
- espaçamento;
- bordas;
- transparência;
- posicionamento.

---

# 19. Organização recomendada da barra

Evite fixar aplicativos demais.

O layout original mantém no dock apenas os aplicativos utilizados com frequência.

Ferramentas administrativas ou ocasionais não precisam ocupar espaço permanente.

Os ícones dos aplicativos podem permanecer com suas cores originais.

O ThalesHUD v1 não exige um pacote personalizado de ícones.

Isso evita manutenção manual sempre que um novo aplicativo for adicionado.

---

# 20. Aplicar o layout

Depois de carregar os módulos:

1. aplique o wallpaper;
2. posicione os módulos de sistema no lado esquerdo;
3. posicione Audio, Mission e Goals no lado direito;
4. mantenha o centro relativamente livre;
5. configure a barra de tarefas;
6. ajuste o espaçamento para sua resolução.

Layout de referência:

![ThalesHUD Desktop](../assets/screenshots/thaleshud-desktop-v1.png)

---

# 21. Reiniciar o Windows

Depois de concluir a configuração, reinicie o Windows.

Após entrar na sessão, confirme:

- Rainmeter iniciou;
- os módulos foram carregados;
- HWiNFO iniciou automaticamente;
- HWiNFO está fornecendo os dados;
- Weather funciona;
- informações do Spotify aparecem;
- Mission funciona;
- Goals funciona;
- Windhawk aplicou a barra de tarefas.

Se as métricas do HWiNFO não aparecerem, mas começarem a funcionar após abrir o HWiNFO manualmente, revise a seção **Inicialização automática do HWiNFO** acima.

---

# 22. Checklist final

```text
[ ] Rainmeter instalado
[ ] Rajdhani instalada
[ ] ThalesHUD instalado
[ ] Settings.inc criado
[ ] Localização configurada
[ ] Weather funcionando
[ ] HWiNFO instalado
[ ] Inicialização automática do HWiNFO habilitada
[ ] Mostrar Sensores na inicialização habilitado
[ ] Minimizar Sensores na inicialização habilitado
[ ] Sensores configurados
[ ] System funcionando após entrar no Windows
[ ] WebNowPlaying instalado
[ ] Spotify funcionando
[ ] Mission funcionando
[ ] Goals funcionando
[ ] Wallpaper aplicado
[ ] Windhawk instalado
[ ] Taskbar Styler instalado
[ ] Dock configurado
[ ] Bandeja do sistema configurada
[ ] Relógio do Windows oculto
[ ] Indicador de idioma oculto
[ ] Layout final organizado
```

---

# 23. Depois de reinstalar o Windows

Se você já utilizava o ThalesHUD antes de formatar o computador, o processo de recuperação é:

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
Desktop restaurado
```

Você não precisa reconstruir os módulos manualmente.

O repositório contém o código necessário para reproduzir a interface.

---

# 24. Documentação relacionada

Configuração:

[CONFIGURATION.pt-BR.md](CONFIGURATION.pt-BR.md)

Barra de tarefas:

[TASKBAR.pt-BR.md](TASKBAR.pt-BR.md)

Solução de problemas:

[TROUBLESHOOTING.pt-BR.md](TROUBLESHOOTING.pt-BR.md)

Voltar para a página principal:

[README](../README.pt-BR.md)

---

## ThalesHUD v1.0.0

Minimalista. Funcional. Reproduzível.