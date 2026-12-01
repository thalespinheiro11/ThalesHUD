# ThalesHUD

🌐 Idiomas: [English](README.md) | [Português](README.pt-BR.md)

![ThalesHUD Desktop](assets/screenshots/thaleshud-desktop-v1.png)

**ThalesHUD** é um HUD minimalista e personalizável para o desktop do Windows, construído com Rainmeter e Windhawk.

O projeto reúne monitoramento do sistema, clima, informações astronômicas, controles do Spotify, missões, objetivos pessoais e uma barra de tarefas personalizada do Windows 11 em uma interface limpa e predominantemente monocromática.

O objetivo principal é simples:

> Criar um desktop bonito, funcional, leve e fácil de reproduzir após uma formatação do Windows.

---

## Recursos

### Relógio

Exibe hora e data em destaque no desktop, em uma interface minimalista. Desde a v1.1 o relógio do Windows também continua visível na barra de tarefas.

### Monitoramento do sistema

Exibe:

- uso da CPU;
- temperatura da CPU;
- uso da GPU;
- temperatura da GPU;
- uso da memória RAM.

As informações do sistema são fornecidas pelo HWiNFO através dos valores de sensores disponibilizados no Registro do Windows.

### Clima

Exibe informações meteorológicas atuais utilizando a API do Open-Meteo.

A localização pode ser configurada através de:

```text
@Resources/Settings.inc
```

Nenhuma chave de API é necessária.

### Celestial

Exibe informações astronômicas em uma interface compacta integrada ao HUD.

### Orbit

Visualização orbital animada e minimalista criada para complementar os módulos astronômicos do ThalesHUD.

### Spotify

Exibe informações e permite controlar a reprodução do Spotify através do WebNowPlaying.

Inclui:

- música atual;
- artista;
- progresso da reprodução;
- tempo decorrido / duração total;
- faixa anterior;
- reproduzir / pausar;
- próxima faixa;
- volume.

O módulo foi configurado para priorizar a reprodução do Spotify e evitar que outras mídias do navegador assumam o controle do gadget sempre que possível.

### Mission

Um sistema simples de fila de tarefas.

Exemplo:

```text
ACTIVE
FINALIZAR PROJETO

GOALS
[ ] ATUALIZAR SITE
[ ] ESCREVER DOCUMENTACAO
[ ] PUBLICAR RELEASE
```

Ao clicar na **missão ativa**, ela é considerada concluída e a primeira tarefa da fila é automaticamente promovida para `ACTIVE`.

Ao clicar em qualquer tarefa dentro de `GOALS`, somente aquela tarefa específica é removida.

Ao clicar em:

```text
MISSION // 01
```

o arquivo de configuração das missões é aberto no Bloco de Notas.

Depois de salvar e fechar o arquivo, o Rainmeter atualiza o módulo automaticamente.

### Goals

Sistema destinado a objetivos de prazo maior, separados em:

```text
PERSONAL
PROJECTS
```

Os itens podem ser concluídos diretamente pelo desktop.

Também é possível editar as informações através do Bloco de Notas clicando em:

```text
GOALS // 01
```

### Dock personalizado do Windows 11

A barra de tarefas do Windows 11 é personalizada utilizando o Windhawk.

O layout final possui:

- dock flutuante para aplicativos;
- bandeja do sistema logo ao lado do dock;
- layout centralizado;
- Wi-Fi;
- volume;
- relógio e data;
- indicador de idioma do teclado oculto;
- elementos desnecessários da bandeja removidos;
- indicadores compactos para aplicativos abertos;
- containers escuros e discretos integrados à estética do HUD.

A barra de tarefas original do Windows continua sendo utilizada por baixo das modificações, preservando suas funcionalidades normais.

---

## Preview

![ThalesHUD Desktop](assets/screenshots/thaleshud-desktop-v1.png)

O wallpaper incluído foi desenvolvido especificamente para o layout do ThalesHUD.

A composição mantém as laterais mais escuras e com menos elementos visuais, criando espaço de respiro para os gadgets enquanto concentra os principais detalhes da arte na região central da tela.

Wallpaper:

```text
assets/wallpapers/thaleshud-cosmic-01.png
```

---

## Requisitos

O ThalesHUD atualmente é desenvolvido para **Windows 11**.

### Necessários

- Windows 11
- Rainmeter
- fonte Rajdhani
- HWiNFO
- WebNowPlaying
- PowerShell
- Windhawk

O PowerShell já está incluído no Windows.

É necessária conexão com a internet para:

- informações meteorológicas;
- integração com Spotify.

---

## Estrutura do projeto

```text
ThalesHUD/
│
├── @Resources/
│   ├── Data/
│   │   ├── Goals.example.inc
│   │   └── Mission.example.inc
│   │
│   ├── Scripts/
│   │   ├── EditGoals.ps1
│   │   ├── EditMission.ps1
│   │   ├── Goals.lua
│   │   ├── Mission.lua
│   │   └── SpotifyPlayer.lua
│   │
│   ├── Settings.example.inc
│   └── Settings.inc
│
├── Audio/
│   └── Audio.ini
│
├── Celestial/
│   └── Celestial.ini
│
├── Clock/
│   └── Clock.ini
│
├── Goals/
│   └── Goals.ini
│
├── Mission/
│   └── Mission.ini
│
├── Orbit/
│   └── Orbit.ini
│
├── System/
│   └── System.ini
│
├── Weather/
│   └── Weather.ini
│
├── assets/
│   ├── screenshots/
│   │   └── thaleshud-desktop-v1.png
│   │
│   └── wallpapers/
│       └── thaleshud-cosmic-01.png
│
├── docs/
│   ├── INSTALLATION.md
│   ├── INSTALLATION.pt-BR.md
│   ├── CONFIGURATION.md
│   ├── CONFIGURATION.pt-BR.md
│   ├── TASKBAR.md
│   ├── TASKBAR.pt-BR.md
│   ├── TROUBLESHOOTING.md
│   └── TROUBLESHOOTING.pt-BR.md
│
├── windhawk/
│   ├── windows-11-taskbar-styler.reg
│   ├── taskbar-tray-system-icon-tweaks.reg
│   └── recuperacao-docklike-puro.reg
│
├── .gitignore
├── README.md
└── README.pt-BR.md
```

> `Settings.inc` existe localmente após a configuração, mas não é versionado pelo Git.

---

## Configuração

As configurações específicas de cada computador ficam armazenadas em:

```text
@Resources/Settings.inc
```

Esse arquivo é intencionalmente ignorado pelo Git.

O repositório fornece um modelo público:

```text
@Resources/Settings.example.inc
```

Após instalar o ThalesHUD, copie:

```text
Settings.example.inc
```

para:

```text
Settings.inc
```

e configure seu ambiente.

Exemplo:

```ini
[Variables]

LocationName=YOUR CITY
LocationRegion=YOUR REGION

Latitude=0
Longitude=0

TemperatureUnit=celsius

HWiNFORAMIndex=0
HWiNFOCPUUsageIndex=1
HWiNFOCPUTempIndex=2
HWiNFOGPUTempIndex=3
HWiNFOGPUUsageIndex=4
```

O projeto não depende de caminhos absolutos específicos do computador do desenvolvedor.

O ThalesHUD foi pensado para funcionar independentemente de:

- nome do usuário do Windows;
- utilização ou não do OneDrive;
- idioma da pasta Documentos;
- localização específica da pasta de skins do Rainmeter.

---

## Instalação

O guia completo de instalação em português está disponível em:

```text
docs/INSTALLATION.pt-BR.md
```

Ele documenta uma instalação limpa do Windows, incluindo:

1. Rainmeter;
2. fonte Rajdhani;
3. HWiNFO;
4. WebNowPlaying;
5. ThalesHUD;
6. configurações locais;
7. Spotify;
8. clima;
9. sensores do sistema;
10. personalização da barra de tarefas com Windhawk;
11. wallpaper;
12. posicionamento final dos módulos.

A ideia é que esse documento seja suficiente para reconstruir o desktop mesmo depois de uma formatação completa.

---

## Configuração da barra de tarefas

A configuração utilizada para transformar a barra de tarefas do Windows 11 em um dock está documentada separadamente em:

```text
docs/TASKBAR.pt-BR.md
```

A personalização utiliza Windhawk com os mods **Windows 11 Taskbar Styler** (tema DockLike) e **Taskbar tray system icon tweaks**. As configurações dos dois estão exportadas em `windhawk/*.reg`.

A bandeja do sistema fica posicionada ao lado do dock de aplicativos, mantendo Wi-Fi e volume facilmente acessíveis.

---

## Funcionamento do Mission

O módulo Mission funciona como uma fila.

Exemplo:

```text
ACTIVE
CONFIGURAR THALESHUD

GOALS
[ ] PERSONALIZAR SISTEMA
[ ] CONFIGURAR CLIMA
[ ] CONFIGURAR SPOTIFY
```

Ao concluir:

```text
CONFIGURAR THALESHUD
```

o módulo automaticamente passa para:

```text
ACTIVE
PERSONALIZAR SISTEMA

GOALS
[ ] CONFIGURAR CLIMA
[ ] CONFIGURAR SPOTIFY
```

A última posição da fila fica vazia automaticamente e pode receber uma nova tarefa posteriormente.

Também é possível concluir uma tarefa específica da fila sem alterar a missão ativa.

---

## Filosofia de design

O ThalesHUD segue alguns princípios simples.

### Utilidade antes de decoração

Todo gadget permanente deve fornecer alguma informação ou funcionalidade útil.

### Dependências mínimas

Se o Windows ou o Rainmeter conseguem resolver alguma necessidade de maneira simples, adicionar outro programa ou serviço deve ser evitado.

### Configuração portátil

Informações específicas do usuário ficam separadas do código principal.

### Reproduzível

Uma instalação limpa do Windows deve conseguir reconstruir o desktop utilizando somente este repositório e as dependências documentadas.

### Simplicidade

Soluções excessivamente complexas são evitadas quando uma alternativa simples consegue entregar praticamente o mesmo resultado.

> O ótimo é inimigo do bom.

---

## Limitações conhecidas

### Bateria de dispositivos Bluetooth

Durante o desenvolvimento, foi investigada a possibilidade de exibir a bateria de headsets Bluetooth diretamente no HUD.

Alguns dispositivos Bluetooth Classic / HFP conseguem apresentar o nível de bateria dentro das Configurações do Windows, mas não disponibilizam esse valor através das interfaces normalmente acessíveis por aplicações desktop.

Como oferecer suporte consistente exigiria uma implementação consideravelmente mais complexa, o monitoramento de bateria de headsets Bluetooth **não faz parte do ThalesHUD v1**.

Essa decisão mantém o projeto simples e reduz dependências desnecessárias.

### Índices do HWiNFO

Os índices utilizados pelos sensores do HWiNFO podem variar entre computadores.

Eles precisam ser configurados individualmente em:

```text
@Resources/Settings.inc
```

### Spotify

As informações do Spotify dependem do WebNowPlaying e de sua integração de mídia correspondente.

Caso as informações de reprodução não apareçam, consulte:

```text
docs/TROUBLESHOOTING.pt-BR.md
```

---

## Depois de formatar o Windows

Um dos principais objetivos de manter o ThalesHUD como um repositório é permitir sua reprodução completa.

Depois de formatar o computador:

1. instale as dependências;
2. clone ou baixe o ThalesHUD;
3. copie o projeto para a pasta de skins do Rainmeter;
4. crie o arquivo `Settings.inc`;
5. configure o HWiNFO;
6. configure o WebNowPlaying;
7. aplique as configurações da barra de tarefas no Windhawk;
8. aplique o wallpaper incluído;
9. carregue os módulos do Rainmeter;
10. ajuste as posições conforme sua resolução.

O procedimento completo estará disponível em:

```text
docs/INSTALLATION.pt-BR.md
```

---

## Personalização

O ThalesHUD foi criado para ser modificado.

Você pode utilizar o projeto como base e alterar:

- localização;
- dispositivo de áudio;
- sensores;
- missões;
- objetivos;
- wallpaper;
- posição dos módulos;
- cores;
- tipografia;
- espaçamento;
- módulos exibidos;
- configuração da barra de tarefas.

As informações específicas do seu computador devem permanecer em:

```text
@Resources/Settings.inc
```

sempre que possível.

Isso permite atualizar ou compartilhar o restante do projeto sem publicar configurações pessoais.

---

## Contribuições

Contribuições, correções e melhorias são bem-vindas.

Caso queira criar sua própria versão do ThalesHUD, você também pode fazer um fork do projeto e adaptar os módulos ao seu desktop.

Ao contribuir, procure manter os princípios principais do projeto:

- simplicidade;
- portabilidade;
- poucas dependências;
- código legível;
- configuração separada de informações pessoais.

---

## Versão

Versão atual:

```text
ThalesHUD v1.0.0
```

---

## Licença

O ThalesHUD é distribuído sob a [Licença MIT](LICENSE).

Você pode utilizar, modificar e redistribuir o projeto conforme os termos da licença.

---

## Créditos

Construído utilizando:

- Rainmeter
- HWiNFO
- WebNowPlaying
- Windhawk
- Open-Meteo

ThalesHUD é um projeto independente da comunidade e não possui afiliação oficial com esses projetos ou seus desenvolvedores.