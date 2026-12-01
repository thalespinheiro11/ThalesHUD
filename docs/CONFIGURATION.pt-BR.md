# Configuração — ThalesHUD

🌐 Idiomas: [English](CONFIGURATION.md) | [Português](CONFIGURATION.pt-BR.md)

Este documento explica como configurar o **ThalesHUD v1.0.0** após a instalação.

O objetivo é manter configurações específicas de cada computador separadas dos arquivos principais das skins, permitindo que o projeto seja versionado, compartilhado e restaurado com segurança.

---

# 1. Visão geral da configuração

O ThalesHUD separa os arquivos reutilizáveis do projeto das configurações locais de cada máquina.

O principal arquivo de configuração local é:

```text
@Resources\Settings.inc
```

Esse arquivo contém configurações que podem variar entre computadores, como:

- localização;
- coordenadas geográficas;
- unidade de temperatura;
- dispositivo de áudio;
- índices dos sensores do HWiNFO.

Como esses valores são específicos de cada máquina, `Settings.inc` é propositalmente ignorado pelo Git.

Um modelo público é fornecido em:

```text
@Resources\Settings.example.inc
```

---

# 2. Criando o Settings.inc

Depois de clonar ou baixar o ThalesHUD, navegue até:

```text
@Resources
```

Você encontrará:

```text
Settings.example.inc
```

Crie uma cópia e renomeie para:

```text
Settings.inc
```

A estrutura final deve conter os dois arquivos:

```text
@Resources
├── Settings.example.inc
└── Settings.inc
```

Não exclua `Settings.example.inc`.

Ele funciona como modelo público de configuração do projeto.

---

# 3. Estrutura do Settings

A configuração padrão segue esta estrutura:

```ini
[Variables]

; ==================================================
; LOCATION
; ==================================================

LocationName=YOUR CITY
LocationRegion=YOUR REGION

Latitude=0
Longitude=0

TemperatureUnit=celsius

; ==================================================
; HWiNFO SENSOR INDEXES
; ==================================================

HWiNFORAMIndex=0
HWiNFOCPUUsageIndex=1
HWiNFOCPUTempIndex=2
HWiNFOGPUTempIndex=3
HWiNFOGPUUsageIndex=4
```

Cada seção é explicada abaixo.

---

# 4. Localização

O módulo Weather exibe a cidade e a região configuradas.

Exemplo:

```ini
LocationName=CURITIBA
LocationRegion=PR
```

Esses valores são apenas identificadores visuais.

Eles não determinam os dados meteorológicos retornados pelo Open-Meteo.

As coordenadas geográficas são responsáveis por isso.

---

# 5. Latitude e longitude

Os dados meteorológicos são obtidos utilizando latitude e longitude.

Exemplo:

```ini
Latitude=-25.4284
Longitude=-49.2733
```

Utilize as coordenadas da cidade ou localização que deseja representar no módulo Weather.

O módulo utiliza essas variáveis ao solicitar os dados ao Open-Meteo.

Estrutura de exemplo:

```text
https://api.open-meteo.com/
```

Nenhuma chave de API é necessária.

---

# 6. Unidade de temperatura

A configuração padrão utiliza:

```ini
TemperatureUnit=celsius
```

O ThalesHUD v1.0.0 foi projetado e testado principalmente utilizando Celsius.

Caso você modifique a implementação do Weather para suportar outra unidade, altere esse valor conforme necessário.

---

# 7. Dispositivo de áudio

O ThalesHUD não precisa do nome de um dispositivo de áudio.

O volume do sistema é controlado pelo ícone nativo de volume do Windows na barra de tarefas (veja [TASKBAR.pt-BR.md](TASKBAR.pt-BR.md)). O módulo do Spotify segue o player do Spotify detectado pelo WebNowPlaying.

Até a versão 1.0.0 havia uma variável `AudioDeviceName` no `Settings.inc`. Ela nunca foi usada e pode ser apagada de arquivos `Settings.inc` existentes.

---

# 8. Índices dos sensores do HWiNFO

O módulo System lê informações de hardware disponibilizadas pelo HWiNFO.

A configuração atual utiliza:

```ini
HWiNFORAMIndex=0
HWiNFOCPUUsageIndex=1
HWiNFOCPUTempIndex=2
HWiNFOGPUTempIndex=3
HWiNFOGPUUsageIndex=4
```

Esses valores correspondem às entradas de sensores disponibilizadas em:

```text
Software\HWiNFO64\VSB
```

A skin System lê valores como:

```text
ValueRaw0
ValueRaw1
ValueRaw2
ValueRaw3
ValueRaw4
```

O índice correto pode variar entre computadores e configurações do HWiNFO.

Não assuma que os números utilizados por outra máquina serão iguais aos seus.

## Inicialização automática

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

Isso permite que o HWiNFO inicie automaticamente, disponibilize os sensores necessários e permaneça minimizado durante o uso normal do Windows.

> O HWiNFO pode não aparecer em **Gerenciador de Tarefas → Aplicativos de inicialização**, pois sua inicialização automática é feita através do Agendador de Tarefas.

---

# 9. Sensores necessários

O ThalesHUD v1.0.0 espera cinco valores de hardware:

```text
Uso de RAM
Uso de CPU
Temperatura da CPU
Temperatura da GPU
Uso da GPU
```

Os nomes exatos dos sensores podem variar conforme o hardware.

Por exemplo, a temperatura da CPU pode aparecer como:

```text
CPU Package
CPU (Tctl/Tdie)
Core Temperatures
```

Os valores da GPU também podem variar entre hardware NVIDIA, AMD e Intel.

Escolha o sensor que melhor representa a métrica desejada.

---

# 10. Encontrando os índices do HWiNFO

Abra o HWiNFO e confirme se os sensores necessários estão disponíveis.

Os valores utilizados pelo ThalesHUD precisam estar disponíveis através da interface de Registro do HWiNFO.

O módulo System atualmente lê:

```text
RegKey=Software\HWiNFO64\VSB
```

com valores baseados nos índices definidos em `Settings.inc`.

Por exemplo:

```ini
HWiNFOCPUUsageIndex=1
```

faz com que a skin leia:

```text
ValueRaw1
```

Se `ValueRaw1` corresponder ao uso da CPU na sua máquina, a configuração está correta.

Se corresponder a outro sensor, altere o índice.

---

# 11. Testando os valores do HWiNFO

Você pode inspecionar os valores do Registro do HWiNFO utilizando PowerShell.

Exemplo:

```powershell
Get-ItemProperty "HKCU:\Software\HWiNFO64\VSB"
```

Dependendo da configuração do HWiNFO, você poderá encontrar valores como:

```text
ValueRaw0
ValueRaw1
ValueRaw2
ValueRaw3
ValueRaw4
```

Compare esses valores com os sensores exibidos atualmente pelo HWiNFO.

Isso ajuda a identificar qual índice pertence a cada métrica.

---

# 12. Mapeamento do módulo System

O módulo System utiliza as variáveis aproximadamente da seguinte forma:

```text
HWiNFORAMIndex
        ↓
Uso de RAM

HWiNFOCPUUsageIndex
        ↓
Uso de CPU

HWiNFOCPUTempIndex
        ↓
Temperatura da CPU

HWiNFOGPUTempIndex
        ↓
Temperatura da GPU

HWiNFOGPUUsageIndex
        ↓
Uso da GPU
```

Depois de alterar os índices, atualize:

```text
System\System.ini
```

através do Rainmeter.

---

# 13. Configuração do Weather

O módulo Weather lê:

```ini
LocationName
LocationRegion
Latitude
Longitude
TemperatureUnit
```

de:

```text
@Resources\Settings.inc
```

Em seguida, o módulo solicita as informações meteorológicas ao Open-Meteo.

Se as informações meteorológicas não aparecerem:

1. confirme sua conexão com a internet;
2. verifique a latitude;
3. verifique a longitude;
4. confirme que `Settings.inc` existe;
5. atualize a skin Weather.

---

# 14. Privacidade da localização

As coordenadas ficam armazenadas localmente em:

```text
Settings.inc
```

e são propositalmente excluídas do Git.

Isso permite que cada usuário configure sua própria localização sem modificar os arquivos públicos do projeto.

Antes de publicar um fork, confirme que:

```text
@Resources/Settings.inc
```

continua sendo ignorado.

---

# 15. WebNowPlaying

O módulo Audio utiliza:

```text
WebNowPlaying
```

para obter informações de mídia.

A implementação atual lê informações como:

```text
título
artista
estado do player
posição
duração
volume
```

O módulo também fornece controles de reprodução.

---

# 16. Comportamento do Spotify

O ThalesHUD foi projetado tendo o Spotify como principal fonte de mídia.

O módulo Audio contém:

```text
@Resources\Scripts\SpotifyPlayer.lua
```

que auxilia no comportamento relacionado ao Spotify.

Como o WebNowPlaying interage com sessões de mídia ativas, ocasionalmente outra fonte de mídia pode aparecer.

Exemplos:

```text
YouTube
Twitch
mídia do navegador
outro player
```

Se isso acontecer, pause ou feche a outra fonte de mídia e teste novamente.

---

# 17. Dados do Mission

O conteúdo do Mission é armazenado separadamente do módulo visual.

O arquivo de dados é:

```text
@Resources\Data\Mission.inc
```

Esse arquivo contém a missão ativa e as tarefas na fila.

São dados pessoais e ficam fora do Git. Na primeira carga, o módulo Mission cria o arquivo a partir de:

```text
@Resources\Data\Mission.example.inc
```

Exemplo de estrutura:

```ini
[Variables]

MissionName=TAREFA ATIVA

Goal1=PRÓXIMA TAREFA
Goal2=OUTRA TAREFA
Goal3=
Goal4=
Goal5=
```

A skin visual é:

```text
Mission\Mission.ini
```

Evite editar `Mission.ini` quando quiser apenas alterar o conteúdo das tarefas.

---

# 18. Editor do Mission

Ao clicar em:

```text
MISSION // 01
```

o arquivo de dados do Mission é aberto para edição.

A ação utiliza:

```text
@Resources\Scripts\EditMission.ps1
```

O script abre:

```text
@Resources\Data\Mission.inc
```

no Bloco de Notas.

Depois de editar:

1. salve o arquivo;
2. feche o Bloco de Notas.

O módulo Mission passará a utilizar os dados atualizados.

---

# 19. Concluindo a missão ativa

A missão ACTIVE é interativa.

Ao clicar na tarefa ativa, ela é marcada como concluída.

A fila é automaticamente reorganizada:

```text
Goal1 → MissionName
Goal2 → Goal1
Goal3 → Goal2
Goal4 → Goal3
Goal5 → Goal4
vazio → Goal5
```

Esse comportamento é controlado por:

```text
@Resources\Scripts\Mission.lua
```

---

# 20. Concluindo uma missão da fila

As missões na fila também são interativas.

Ao clicar diretamente em uma tarefa da fila, somente aquele item específico é removido.

Exemplo:

Antes:

```text
ACTIVE
Tarefa A

GOALS
Tarefa B
Tarefa C
Tarefa D
Tarefa E
Tarefa F
```

Se `Tarefa D` for concluída:

```text
ACTIVE
Tarefa A

GOALS
Tarefa B
Tarefa C
Tarefa E
Tarefa F
```

A tarefa ativa não é alterada.

Os itens restantes sobem automaticamente.

---

# 21. Editando o Mission manualmente

Você também pode editar:

```text
@Resources\Data\Mission.inc
```

manualmente.

Mantenha a seguinte estrutura:

```ini
[Variables]

MissionName=
Goal1=
Goal2=
Goal3=
Goal4=
Goal5=
```

Não remova:

```ini
[Variables]
```

O Rainmeter precisa dessa seção para carregar os valores corretamente.

---

# 22. Dados do Goals

Os Goals são armazenados em:

```text
@Resources\Data\Goals.inc
```

Assim como o `Mission.inc`, ele fica fora do Git e é criado na primeira carga a partir do `Goals.example.inc`.

A versão atual organiza os objetivos em duas categorias:

```text
PERSONAL
PROJECTS
```

O módulo visual é:

```text
Goals\Goals.ini
```

---

# 23. Editor do Goals

Clique em:

```text
GOALS // 01
```

para abrir o arquivo de dados dos Goals.

A ação utiliza:

```text
@Resources\Scripts\EditGoals.ps1
```

Depois de editar:

1. salve o arquivo;
2. feche o Bloco de Notas.

---

# 24. Concluindo Goals

Os Goals podem ser clicados diretamente.

Quando um objetivo é concluído, os itens restantes daquela categoria são reorganizados automaticamente.

Esse comportamento é controlado por:

```text
@Resources\Scripts\Goals.lua
```

A estrutura visual permanece inalterada.

---

# 25. Editando Goals manualmente

Você pode editar manualmente:

```text
@Resources\Data\Goals.inc
```

Mantenha intacta a estrutura esperada das variáveis.

Não remova a seção:

```ini
[Variables]
```

---

# 26. Módulo Clock

O módulo Clock não exige configuração específica da máquina.

Ele utiliza o horário do sistema Windows.

A skin é:

```text
Clock\Clock.ini
```

Se o horário exibido estiver incorreto, verifique primeiro as configurações de data, hora e fuso horário do Windows.

---

# 27. Módulo Celestial

O módulo Celestial fornece informações astronômicas decorativas.

A skin é:

```text
Celestial\Celestial.ini
```

Sua finalidade é principalmente visual e temática.

Ele não exige o mesmo tipo de configuração específica da máquina utilizado pelo Weather ou System.

---

# 28. Módulo Orbit

O módulo Orbit fornece a visualização orbital central.

A skin é:

```text
Orbit\Orbit.ini
```

Ele é principalmente um componente visual e não exige configuração local.

---

# 29. Fonte

O ThalesHUD utiliza:

```text
Rajdhani
```

Os arquivos das skins referenciam a fonte através de variáveis como:

```ini
FontName=Rajdhani
```

e:

```ini
FontFace=#FontName#
```

Instale a Rajdhani antes de investigar diferenças no layout.

Uma fonte alternativa pode alterar:

- largura do texto;
- alinhamento;
- espaçamento;
- dimensões dos módulos.

---

# 30. Resolução da tela

O layout de referência foi criado para:

```text
1920 × 1080
```

Outras resoluções podem exigir reposicionamento manual.

As posições das skins do Rainmeter não são necessariamente idênticas entre:

- resoluções;
- níveis de escala;
- configurações de monitores.

Os módulos ainda podem funcionar normalmente.

---

# 31. Escala do Windows

O ambiente de referência utiliza a escala padrão do Windows.

Se o seu sistema utilizar:

```text
125%
150%
175%
```

ou outro valor, alguns espaçamentos visuais podem ficar diferentes.

Se necessário, reposicione as skins manualmente.

---

# 32. Wallpaper

O wallpaper de referência está armazenado em:

```text
assets\wallpapers
```

O wallpaper original do ThalesHUD utiliza:

```text
1920 × 1080
16:9
```

Se sua tela utilizar outra proporção, o Windows poderá recortar a imagem.

Escolha a opção de ajuste de plano de fundo que funcionar melhor para sua tela.

---

# 33. Configuração da barra de tarefas

A personalização da barra de tarefas não é controlada pelo Rainmeter.

Ela utiliza:

```text
Windhawk
Windows 11 Taskbar Styler
DockLike
```

A configuração detalhada está documentada separadamente:

[TASKBAR.pt-BR.md](TASKBAR.pt-BR.md)

---

# 34. Filosofia de configuração local

O ThalesHUD separa:

```text
código reutilizável
```

de:

```text
configuração específica da máquina
```

Sempre que possível, evite colocar valores pessoais ou específicos do hardware diretamente em:

```text
*.ini
*.lua
*.ps1
```

Quando apropriado, prefira armazenar valores configuráveis em:

```text
@Resources\Settings.inc
```

---

# 35. Git e Settings.inc

O `.gitignore` do projeto contém:

```gitignore
@Resources/Settings.inc
@Resources/Data/Mission.inc
@Resources/Data/Goals.inc
```

Isso impede que configurações locais, missões e objetivos sejam adicionados ao Git. O repositório guarda só os modelos `*.example.inc`.

Você pode confirmar com:

```powershell
git check-ignore -v "@Resources/Settings.inc"
```

A saída esperada deve fazer referência a:

```text
.gitignore
```

---

# 36. Atualizando o modelo público

Se uma versão futura adicionar uma nova variável de configuração local, atualize:

```text
@Resources\Settings.example.inc
```

Exemplo:

```ini
NewSetting=YOUR VALUE
```

Depois documente a nova variável aqui.

Não coloque seu valor pessoal no modelo público.

---

# 37. Fluxo seguro de configuração

Fluxo recomendado:

```text
Settings.example.inc
        ↓
copiar
        ↓
Settings.inc
        ↓
configurar valores locais
        ↓
testar
        ↓
manter Settings.inc fora do Git
```

Isso mantém o repositório reutilizável.

---

# 38. Depois de alterar a configuração

Depois de modificar `Settings.inc`, atualize a skin afetada.

Por exemplo:

```text
Configuração do Weather alterada
        ↓
Atualizar Weather.ini
```

ou:

```text
Índices do HWiNFO alterados
        ↓
Atualizar System.ini
```

Você também pode utilizar:

```text
Rainmeter → Atualizar tudo
```

---

# 39. Backup

O repositório público não funciona como backup de:

```text
Settings.inc
```

porque esse arquivo é propositalmente ignorado.

Se quiser preservar suas configurações locais para uma futura reinstalação do Windows, faça um backup privado de:

```text
@Resources\Settings.inc
```

Não publique esse backup sem antes revisar seu conteúdo.

---

# 40. Segurança

Antes de fazer commit, verifique se existem:

- senhas;
- tokens;
- chaves de API;
- caminhos privados;
- informações pessoais;
- identificadores específicos da máquina.

Um comando útil é:

```powershell
git diff --cached
```

Revise o que será incluído no commit antes de enviar.

---

# 41. Ordem recomendada de configuração

Para uma nova instalação:

```text
1. Instalar dependências
2. Instalar Rajdhani
3. Criar Settings.inc
4. Configurar localização
5. Configurar dispositivo de áudio
6. Configurar HWiNFO
7. Habilitar inicialização automática do HWiNFO
8. Configurar WebNowPlaying
9. Carregar módulos do Rainmeter
10. Configurar Windhawk
11. Aplicar wallpaper
12. Posicionar módulos
```

---

# 42. Checklist de configuração

Antes de considerar a configuração concluída:

```text
[ ] Settings.inc criado
[ ] Localização configurada
[ ] Coordenadas configuradas
[ ] Dispositivo de áudio configurado
[ ] Índices do HWiNFO configurados
[ ] Inicialização automática do HWiNFO habilitada
[ ] Sensores do HWiNFO funcionando após entrar no Windows
[ ] WebNowPlaying funcionando
[ ] Mission editável
[ ] Conclusão do Mission funcionando
[ ] Goals editável
[ ] Conclusão dos Goals funcionando
[ ] Weather funcionando
[ ] Métricas do System funcionando
[ ] Fonte instalada
[ ] Barra de tarefas configurada
[ ] Wallpaper aplicado
```

---

# 43. Solução de problemas

Se algo não funcionar, consulte:

[TROUBLESHOOTING.pt-BR.md](TROUBLESHOOTING.pt-BR.md)

Para instalação:

[INSTALLATION.pt-BR.md](INSTALLATION.pt-BR.md)

Para configuração da barra de tarefas:

[TASKBAR.pt-BR.md](TASKBAR.pt-BR.md)

---

## ThalesHUD v1.0.0

Configuração concluída.