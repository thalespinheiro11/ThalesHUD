# Configuração do ThalesHUD

🌐 Idiomas: [English](CONFIGURATION.md) | [Português](CONFIGURATION.pt-BR.md)

Este documento descreve as principais configurações do ThalesHUD depois da instalação.

Para o processo completo de instalação, consulte:

[INSTALLATION.pt-BR.md](INSTALLATION.pt-BR.md)

---

# 1. Arquivos de configuração

O ThalesHUD separa código e configurações locais.

O modelo público é:

```text
@Resources\Settings.example.inc
```

A configuração utilizada pelo computador é:

```text
@Resources\Settings.inc
```

`Settings.inc` não é versionado pelo Git.

Isso permite manter informações específicas de cada computador fora do repositório.

---

# 2. Criando Settings.inc

Dentro de:

```text
ThalesHUD\@Resources
```

copie:

```text
Settings.example.inc
```

e renomeie a cópia para:

```text
Settings.inc
```

A estrutura deverá ficar:

```text
@Resources/
├── Data/
├── Scripts/
├── Settings.example.inc
└── Settings.inc
```

Não renomeie ou remova `Settings.example.inc`.

---

# 3. Estrutura de Settings.inc

A configuração padrão possui:

```ini
[Variables]

LocationName=YOUR CITY
LocationRegion=YOUR REGION

Latitude=0
Longitude=0

TemperatureUnit=celsius

AudioDeviceName=YOUR AUDIO DEVICE

HWiNFORAMIndex=0
HWiNFOCPUUsageIndex=1
HWiNFOCPUTempIndex=2
HWiNFOGPUTempIndex=3
HWiNFOGPUUsageIndex=4
```

---

# 4. Localização

Configure:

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

Latitude e longitude são utilizadas pelos módulos que precisam de informações geográficas.

Use coordenadas em formato decimal.

---

# 5. Unidade de temperatura

Por padrão:

```ini
TemperatureUnit=celsius
```

A versão atual foi desenvolvida principalmente utilizando Celsius.

---

# 6. Weather

O módulo está localizado em:

```text
Weather\Weather.ini
```

Ele utiliza o serviço Open-Meteo.

Nenhuma API key é necessária.

As coordenadas são obtidas através de:

```text
@Resources\Settings.inc
```

Depois de alterar a localização:

1. salve `Settings.inc`;
2. abra o Rainmeter;
3. atualize `Weather`;
4. confirme a nova localização e temperatura.

---

# 7. System

O módulo:

```text
System\System.ini
```

exibe informações de hardware.

A versão atual monitora:

```text
RAM
CPU Usage
CPU Temperature
GPU Usage
GPU Temperature
```

Os sensores são obtidos através do HWiNFO.

---

# 8. Integração com HWiNFO

O ThalesHUD lê valores publicados pelo HWiNFO através do Registro do Windows.

O caminho utilizado pela versão atual é:

```text
Software\HWiNFO64\VSB
```

Os valores utilizados pelo `System.ini` seguem o formato:

```text
ValueRaw0
ValueRaw1
ValueRaw2
...
```

Por isso existem índices configuráveis em `Settings.inc`.

Exemplo:

```ini
HWiNFORAMIndex=0
HWiNFOCPUUsageIndex=1
HWiNFOCPUTempIndex=2
HWiNFOGPUTempIndex=3
HWiNFOGPUUsageIndex=4
```

O índice correto pode variar entre computadores e configurações do HWiNFO.

Não assuma que os números utilizados por outra máquina serão iguais aos seus.

---

# 9. Sensores necessários

Configure no HWiNFO valores equivalentes a:

```text
RAM Usage
CPU Total Usage
CPU Temperature
GPU Temperature
GPU Usage
```

Depois associe cada posição ao respectivo índice em:

```text
Settings.inc
```

Exemplo conceitual:

```text
ValueRaw0 → RAM
ValueRaw1 → CPU Usage
ValueRaw2 → CPU Temperature
ValueRaw3 → GPU Temperature
ValueRaw4 → GPU Usage
```

resulta em:

```ini
HWiNFORAMIndex=0
HWiNFOCPUUsageIndex=1
HWiNFOCPUTempIndex=2
HWiNFOGPUTempIndex=3
HWiNFOGPUUsageIndex=4
```

---

# 10. Testando System

Depois de configurar os sensores:

1. mantenha o HWiNFO em execução;
2. atualize `System.ini`;
3. gere alguma carga no computador;
4. observe CPU e GPU;
5. confirme se os valores mudam.

Valores permanentemente zerados normalmente indicam índice incorreto ou valor não publicado pelo HWiNFO.

---

# 11. Audio

O módulo de áudio está em:

```text
Audio\Audio.ini
```

Ele utiliza WebNowPlaying para receber informações de mídia.

São exibidos:

```text
Track
Artist
Progress
Position
Duration
Volume
Playback State
```

Também existem controles para:

```text
Previous
Play / Pause
Next
```

---

# 12. WebNowPlaying

O WebNowPlaying deve estar instalado e funcionando antes de carregar completamente o módulo Audio.

Se nenhuma mídia estiver disponível, o módulo pode permanecer sem informações de reprodução.

A integração exata depende do player e da forma como a mídia está sendo reproduzida.

---

# 13. Spotify

A implementação atual possui lógica adicional em:

```text
@Resources\Scripts\SpotifyPlayer.lua
```

Esse script auxilia o comportamento do módulo relacionado ao Spotify.

Depois de configurar WebNowPlaying:

1. abra o Spotify;
2. reproduza uma música;
3. atualize `Audio.ini`;
4. confirme música e artista;
5. teste Play/Pause;
6. teste Previous;
7. teste Next.

---

# 14. Dispositivo de áudio

O dispositivo pode ser configurado em:

```ini
AudioDeviceName=YOUR AUDIO DEVICE
```

Use o nome apresentado pelo Windows.

Evite colocar o nome do seu dispositivo diretamente em `Audio.ini`.

Configurações específicas de hardware devem permanecer em:

```text
Settings.inc
```

---

# 15. Mission

Os dados do Mission ficam em:

```text
@Resources\Data\Mission.inc
```

Estrutura:

```ini
[Variables]

MissionName=SETUP THALESHUD

Goal1=CUSTOMIZE SYSTEM
Goal2=CONFIGURE WEATHER
Goal3=CONFIGURE SPOTIFY
Goal4=CHOOSE WALLPAPER
Goal5=
```

`MissionName` representa a tarefa ativa.

`Goal1` até `Goal5` representam a fila.

---

# 16. Concluir a missão ativa

Clique no texto da missão abaixo de:

```text
ACTIVE
```

A missão atual será removida.

A fila avança automaticamente:

```text
Goal1 → MissionName
Goal2 → Goal1
Goal3 → Goal2
Goal4 → Goal3
Goal5 → Goal4
vazio → Goal5
```

Isso permite utilizar o gadget como uma pequena fila de execução.

---

# 17. Concluir uma tarefa fora de ordem

As tarefas dentro de `GOALS` também são clicáveis.

Ao clicar em uma tarefa específica:

1. somente ela é removida;
2. as tarefas abaixo sobem;
3. a missão ACTIVE permanece inalterada.

---

# 18. Editar Mission

Clique em:

```text
MISSION // 01
```

O script:

```text
@Resources\Scripts\EditMission.ps1
```

abre os dados no Bloco de Notas.

Depois de editar:

1. salve;
2. feche o Bloco de Notas;
3. o módulo será atualizado.

---

# 19. Goals

Os objetivos de prazo maior ficam em:

```text
@Resources\Data\Goals.inc
```

As categorias da versão atual são:

```text
PERSONAL
PROJECTS
```

Exemplo:

```ini
[Variables]

Personal1=ADD YOUR PERSONAL GOAL
Personal2=
Personal3=
Personal4=

Project1=ADD YOUR PROJECT GOAL
Project2=
Project3=
Project4=
```

---

# 20. Concluir Goals

Clique diretamente em um objetivo para removê-lo.

Os itens restantes são compactados automaticamente para evitar espaços vazios entre objetivos.

---

# 21. Editar Goals

Clique em:

```text
GOALS // 01
```

O script:

```text
@Resources\Scripts\EditGoals.ps1
```

abre o arquivo de dados no Bloco de Notas.

Depois de salvar e fechar o editor, o módulo é atualizado.

---

# 22. Clock

O módulo está localizado em:

```text
Clock\Clock.ini
```

Ele utiliza o horário e a data fornecidos pelo próprio Windows.

Não é necessária uma API externa.

---

# 23. Celestial

O módulo está localizado em:

```text
Celestial\Celestial.ini
```

Ele fornece informações astronômicas em uma apresentação compacta integrada ao restante do HUD.

As configurações geográficas compartilhadas devem permanecer em `Settings.inc`.

---

# 24. Orbit

O módulo está localizado em:

```text
Orbit\Orbit.ini
```

Sua função é principalmente visual.

Ele complementa o bloco astronômico sem exigir configuração específica do usuário na instalação padrão.

---

# 25. Fonte

A identidade visual da versão 1 utiliza:

```text
Rajdhani
```

Os módulos normalmente definem:

```ini
FontName=Rajdhani
```

e posteriormente:

```ini
FontFace=#FontName#
```

Alterar `FontName` permite experimentar outra tipografia.

Mudanças de fonte podem alterar largura, altura e alinhamento dos elementos.

---

# 26. Personalização visual

Os arquivos `.ini` podem ser personalizados para alterar:

- cores;
- transparência;
- tamanho;
- tipografia;
- espaçamento;
- alinhamento;
- posição;
- textos.

Antes de modificar significativamente um módulo, mantenha uma cópia funcional ou utilize Git para controlar as alterações.

---

# 27. Caminhos

Evite caminhos absolutos como:

```text
C:\Users\Nome\...
```

Prefira recursos fornecidos pelo Rainmeter, variáveis de ambiente ou caminhos relativos.

O projeto foi estruturado dessa forma para continuar funcionando independentemente do nome do usuário ou uso do OneDrive.

---

# 28. Configurações privadas

Não coloque no código versionado:

- senhas;
- tokens;
- API keys privadas;
- caminhos pessoais;
- informações específicas desnecessárias;
- credenciais.

Quando uma configuração for específica da máquina, utilize:

```text
Settings.inc
```

Esse arquivo está no `.gitignore`.

---

# 29. Aplicando alterações

Depois de modificar arquivos `.ini` ou `.inc`:

1. salve o arquivo;
2. atualize a skin correspondente no Rainmeter.

Alguns módulos interativos já executam atualização automaticamente.

---

# 30. Próximos documentos

Instalação:

[INSTALLATION.pt-BR.md](INSTALLATION.pt-BR.md)

Taskbar:

[TASKBAR.pt-BR.md](TASKBAR.pt-BR.md)

Solução de problemas:

[TROUBLESHOOTING.pt-BR.md](TROUBLESHOOTING.pt-BR.md)

Página principal:

[README em Português](../README.pt-BR.md)

---

## ThalesHUD v1.0.0

Configuração portátil, simples e reproduzível.