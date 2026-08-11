# Instalação do ThalesHUD

🌐 Idiomas: [English](INSTALLATION.md) | [Português](INSTALLATION.pt-BR.md)

Este guia explica como instalar o **ThalesHUD** em uma instalação do Windows 11.

O objetivo é permitir que o desktop seja reconstruído mesmo depois de uma formatação completa, sem depender de caminhos, configurações ou arquivos específicos do computador original.

> O ThalesHUD foi desenvolvido e testado no Windows 11.

---

## 1. Resultado esperado

Ao concluir a instalação, o desktop terá:

- relógio e data pelo Rainmeter;
- monitoramento de CPU, GPU e RAM;
- informações meteorológicas;
- informações astronômicas;
- visualização orbital;
- controles e informações do Spotify;
- sistema interativo de missões;
- sistema interativo de objetivos;
- barra de tarefas personalizada;
- dock centralizado;
- wallpaper preparado para o layout do HUD.

O resultado de referência pode ser visto abaixo:

![ThalesHUD Desktop](../assets/screenshots/thaleshud-desktop-v1.png)

---

# 2. Dependências

Antes de instalar o ThalesHUD, prepare as seguintes dependências:

- Rainmeter;
- fonte Rajdhani;
- HWiNFO;
- WebNowPlaying;
- Windhawk.

O Windows PowerShell também é utilizado pelos módulos Mission e Goals, mas já faz parte do Windows.

---

# 3. Instalar o Rainmeter

Instale o Rainmeter utilizando sua versão estável mais recente.

Após a instalação, abra o Rainmeter pelo menos uma vez para que a pasta de skins seja criada.

Normalmente, ela estará dentro da pasta Documentos:

```text
Rainmeter\Skins
```

Não é necessário assumir um caminho absoluto como:

```text
C:\Users\usuario\Documents\Rainmeter\Skins
```

pois o Windows pode utilizar:

- outro nome de usuário;
- OneDrive;
- `Documents`;
- `Documentos`;
- outro redirecionamento da pasta pessoal.

---

# 4. Instalar a fonte Rajdhani

O ThalesHUD utiliza a fonte:

```text
Rajdhani
```

Instale a família Rajdhani no Windows antes de carregar as skins.

Depois da instalação, reiniciar o Rainmeter é recomendado caso ele já estivesse aberto.

---

# 5. Baixar o ThalesHUD

O projeto pode ser obtido de duas maneiras.

## Opção A — Git

Clone o repositório:

```powershell
git clone <URL-DO-REPOSITORIO>
```

> O endereço definitivo será incluído após a publicação do repositório.

## Opção B — Download pelo GitHub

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

para a pasta de skins do Rainmeter.

A estrutura final deverá ser semelhante a:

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

não é distribuído pelo Git.

Isso é intencional.

Ele contém configurações específicas do computador do usuário.

O projeto fornece:

```text
@Resources\Settings.example.inc
```

Faça uma cópia desse arquivo e renomeie a cópia para:

```text
Settings.inc
```

A pasta ficará assim:

```text
@Resources
├── Data
├── Scripts
├── Settings.example.inc
└── Settings.inc
```

Nunca é necessário alterar o `Settings.example.inc` para configurar sua instalação.

---

# 8. Configurar localização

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

As coordenadas são utilizadas pelos módulos que dependem de localização.

---

# 9. Configurar clima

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

Se a localização ou temperatura não aparecer corretamente, consulte:

```text
TROUBLESHOOTING.pt-BR.md
```

---

# 10. Configurar o HWiNFO

O módulo System utiliza informações disponibilizadas pelo HWiNFO.

Instale e abra o HWiNFO.

O ThalesHUD espera encontrar valores dos sensores através do Registro do Windows.

Os índices utilizados são configurados em:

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

Configure os sensores necessários para:

- RAM;
- uso da CPU;
- temperatura da CPU;
- temperatura da GPU;
- uso da GPU.

Depois carregue:

```text
ThalesHUD\System\System.ini
```

Confirme que os valores estão sendo atualizados.

A configuração detalhada dos sensores será explicada em:

```text
CONFIGURATION.pt-BR.md
```

---

# 11. Configurar WebNowPlaying

O módulo Audio utiliza:

```text
WebNowPlaying
```

para obter informações de mídia.

Instale o WebNowPlaying de acordo com as instruções do projeto.

Dependendo da forma como o Spotify estiver sendo utilizado, também pode ser necessária a integração correspondente com o navegador ou player.

Depois da configuração, carregue:

```text
ThalesHUD\Audio\Audio.ini
```

O módulo deverá apresentar informações como:

- música;
- artista;
- progresso;
- tempo;
- estado da reprodução;
- volume.

Também deverão funcionar:

- faixa anterior;
- play / pause;
- próxima faixa.

Caso outra mídia do navegador seja exibida no lugar do Spotify, consulte:

```text
TROUBLESHOOTING.pt-BR.md
```

---

# 12. Configurar dispositivo de áudio

Abra:

```text
@Resources\Settings.inc
```

Localize:

```ini
AudioDeviceName=YOUR AUDIO DEVICE
```

Substitua pelo nome do dispositivo utilizado no Windows.

Exemplo:

```ini
AudioDeviceName=MY HEADPHONES
```

Utilize o nome reconhecido pelo Windows.

Não coloque nomes específicos de dispositivos diretamente nos arquivos `.ini` dos módulos.

---

# 13. Mission

Carregue:

```text
ThalesHUD\Mission\Mission.ini
```

O arquivo de dados está em:

```text
@Resources\Data\Mission.inc
```

A estrutura é:

```ini
[Variables]

MissionName=SETUP THALESHUD

Goal1=CUSTOMIZE SYSTEM
Goal2=CONFIGURE WEATHER
Goal3=CONFIGURE SPOTIFY
Goal4=CHOOSE WALLPAPER
Goal5=
```

## Interações

Clique na missão `ACTIVE` para concluí-la.

Quando isso acontece:

```text
Goal1
```

é promovida automaticamente para:

```text
MissionName
```

As demais tarefas avançam uma posição e o último espaço fica vazio.

Também é possível clicar diretamente em qualquer item de `GOALS` para concluí-lo individualmente.

Para editar as informações manualmente, clique em:

```text
MISSION // 01
```

O arquivo será aberto no Bloco de Notas.

Salve e feche o editor para aplicar as alterações.

---

# 14. Goals

Carregue:

```text
ThalesHUD\Goals\Goals.ini
```

Os dados estão armazenados em:

```text
@Resources\Data\Goals.inc
```

As categorias disponíveis são:

```text
PERSONAL
PROJECTS
```

Clique em um objetivo para marcá-lo como concluído e removê-lo.

Os itens restantes serão reorganizados automaticamente.

Para editar os objetivos, clique em:

```text
GOALS // 01
```

Edite o arquivo no Bloco de Notas, salve e feche.

---

# 15. Carregar os módulos

No Rainmeter, carregue:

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

Posicione os módulos conforme desejar.

A composição original utiliza os módulos de informação do sistema no lado esquerdo e os módulos pessoais/interativos no lado direito.

O centro permanece livre para preservar o wallpaper e a área de trabalho.

---

# 16. Instalar o wallpaper

O wallpaper oficial da primeira versão está incluído em:

```text
assets\wallpapers\thaleshud-cosmic-01.png
```

A imagem foi criada em:

```text
1920 × 1080
16:9
```

Ela possui áreas de menor contraste nas laterais para melhorar a leitura dos módulos.

Você não é obrigado a utilizar esse wallpaper.

Ao escolher outro, wallpapers com menos detalhes nas extremidades geralmente funcionam melhor com o layout original do ThalesHUD.

---

# 17. Instalar o Windhawk

Instale o Windhawk.

O Windhawk é utilizado apenas para a personalização da barra de tarefas.

O Rainmeter e os módulos do ThalesHUD continuam funcionando sem ele.

No Windhawk, instale o mod:

```text
Windows 11 Taskbar Styler
```

A configuração utilizada pela versão original do ThalesHUD é baseada no estilo DockLike.

---

# 18. Configurar a barra de tarefas

A configuração da barra de tarefas possui várias alterações específicas e, por isso, foi separada deste guia.

Siga:

```text
TASKBAR.pt-BR.md
```

Esse documento explica como reproduzir:

- dock flutuante;
- container dos aplicativos;
- container da bandeja do sistema;
- Wi-Fi;
- volume;
- remoção do relógio;
- remoção da data;
- remoção do indicador de idioma;
- indicadores compactos dos aplicativos;
- espaçamento;
- bordas;
- transparência;
- posicionamento.

---

# 19. Organização recomendada da barra

Evite manter muitos aplicativos fixados.

A proposta original utiliza apenas os aplicativos acessados com frequência.

Aplicativos administrativos ou utilizados ocasionalmente não precisam permanecer no dock.

Isso ajuda a preservar o layout compacto.

Os ícones dos aplicativos podem permanecer em suas cores originais.

A versão 1.0 não exige icon packs personalizados.

Essa decisão evita manutenção manual sempre que um novo aplicativo for adicionado.

---

# 20. Aplicar o layout

Depois de carregar todos os módulos:

1. aplique o wallpaper;
2. posicione os módulos de sistema no lado esquerdo;
3. posicione Audio, Mission e Goals no lado direito;
4. deixe o centro da tela livre;
5. configure a taskbar;
6. ajuste os espaçamentos para sua resolução.

O layout de referência é:

![ThalesHUD Desktop](../assets/screenshots/thaleshud-desktop-v1.png)

---

# 21. Reiniciar o computador

Depois de concluir toda a configuração, reinicie o Windows.

Confirme após o login:

- Rainmeter iniciou;
- os módulos foram carregados;
- HWiNFO está fornecendo dados;
- Weather está funcionando;
- Spotify aparece corretamente;
- Mission funciona;
- Goals funciona;
- Windhawk aplicou a taskbar.

---

# 22. Checklist final

Use este checklist depois da instalação:

```text
[ ] Rainmeter instalado
[ ] Rajdhani instalada
[ ] ThalesHUD instalado
[ ] Settings.inc criado
[ ] Localização configurada
[ ] Weather funcionando
[ ] HWiNFO instalado
[ ] Sensores configurados
[ ] System funcionando
[ ] WebNowPlaying instalado
[ ] Spotify funcionando
[ ] Mission funcionando
[ ] Goals funcionando
[ ] Wallpaper aplicado
[ ] Windhawk instalado
[ ] Taskbar Styler instalado
[ ] Dock configurado
[ ] Tray configurado
[ ] Relógio do Windows oculto
[ ] Idioma do teclado oculto
[ ] Layout final organizado
```

---

# 23. Depois de formatar o Windows

Se você já utilizava o ThalesHUD antes da formatação, o processo de recuperação é:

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
Desktop restaurado
```

Não é necessário reconstruir os módulos manualmente.

O repositório contém o código necessário para reproduzir a interface.

---

# 24. Próximos documentos

Configuração detalhada:

```text
CONFIGURATION.pt-BR.md
```

Taskbar:

```text
TASKBAR.pt-BR.md
```

Problemas conhecidos:

```text
TROUBLESHOOTING.pt-BR.md
```

Voltar para a página principal:

[README em Português](../README.pt-BR.md)

---

## ThalesHUD v1.0.0

Minimal. Functional. Reproducible.