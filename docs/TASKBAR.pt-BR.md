# Configuração da Taskbar — ThalesHUD

🌐 Idiomas: [English](TASKBAR.md) | [Português](TASKBAR.pt-BR.md)

Este documento descreve a personalização da barra de tarefas utilizada no **ThalesHUD v1.0.0**.

O objetivo é transformar a taskbar padrão do Windows 11 em uma interface compacta semelhante a um dock, mantendo as funcionalidades nativas do sistema.

Resultado de referência:

![ThalesHUD Desktop](../assets/screenshots/thaleshud-desktop-v1.png)

---

# 1. Objetivo

A configuração original do ThalesHUD utiliza:

- aplicativos centralizados;
- container flutuante para aplicativos;
- container separado para controles do sistema;
- Wi-Fi próximo aos aplicativos;
- volume próximo aos aplicativos;
- menu de ícones ocultos (`^`);
- relógio e data removidos;
- indicador de idioma removido;
- elementos desnecessários removidos;
- indicadores de aplicativos abertos mais discretos;
- fundo escuro translúcido;
- bordas discretas;
- cantos arredondados.

A ideia não é substituir completamente a barra de tarefas do Windows.

O Windows continua utilizando sua taskbar normal, enquanto o Windhawk modifica sua aparência.

---

# 2. Dependência

A personalização utiliza:

```text
Windhawk
```

e o mod:

```text
Windows 11 Taskbar Styler
```

O ThalesHUD continuará funcionando sem o Windhawk, mas a taskbar permanecerá com a aparência padrão do Windows.

---

# 3. Instalar o Windhawk

Instale o Windhawk e abra o aplicativo.

Depois:

1. procure por `Windows 11 Taskbar Styler`;
2. instale o mod;
3. abra suas configurações.

---

# 4. Tema base

A configuração do ThalesHUD foi construída utilizando uma abordagem baseada no estilo:

```text
DockLike
```

O DockLike fornece uma boa base para transformar a barra de tarefas em uma estrutura compacta e centralizada.

A partir dele, foram realizados ajustes adicionais para combinar a taskbar com a estética do ThalesHUD.

> A aparência ou os nomes das opções podem mudar entre versões do Windows, Windhawk e Windows 11 Taskbar Styler.

---

# 5. Estrutura visual

O resultado desejado é aproximadamente:

```text
              ┌──────────────────────────────┐ ┌──────────────┐
              │ APP APP APP APP APP APP APP  │ │ ^  Wi-Fi  🔊 │
              └──────────────────────────────┘ └──────────────┘
```

Existem dois containers visuais:

```text
APPLICATION DOCK
```

e:

```text
SYSTEM CONTROLS
```

Os dois ficam próximos um do outro e centralizados na região inferior da tela.

---

# 6. Elementos removidos

A versão original do ThalesHUD não utiliza na taskbar:

```text
Clock
Date
Keyboard Language
```

O relógio e a data já são apresentados pelo módulo:

```text
Clock\Clock.ini
```

Por isso, mantê-los também na taskbar seria redundante.

---

# 7. Aplicativos fixados

O dock deve conter apenas aplicativos utilizados com frequência.

A proposta não é transformar a barra em uma lista completa dos programas instalados.

Uma quantidade menor de aplicativos ajuda a manter:

- simetria;
- espaço;
- leitura;
- aparência de dock.

Aplicativos administrativos ou pouco utilizados podem ser acessados pelo menu Iniciar ou pesquisa do Windows.

---

# 8. Ícones dos aplicativos

A versão 1.0 mantém os ícones originais dos aplicativos.

Durante o desenvolvimento foi considerada a criação de um icon pack monocromático.

A ideia foi descartada porque exigiria manutenção manual para cada novo aplicativo.

Manter os ícones originais oferece:

- reconhecimento imediato;
- nenhuma manutenção adicional;
- compatibilidade com novos aplicativos;
- instalação mais simples.

A interface ao redor dos ícones permanece predominantemente monocromática.

---

# 9. Container da bandeja do sistema

No:

```text
Windows 11 Taskbar Styler
```

acesse:

```text
Control styles
```

Adicione um item utilizando o target:

```text
Grid#SystemTrayFrameGrid
```

Styles utilizados:

```text
Margin=0,1,0,4
CornerRadius=8
Background=#CC111111
BorderThickness=1
BorderBrush=#40FFFFFF
Padding=2,0,2,0
```

Essa configuração cria o pequeno container flutuante utilizado para:

```text
^
Wi-Fi
Volume
```

---

# 10. Explicação dos estilos do tray

## Margin

```text
Margin=0,1,0,4
```

O espaço inferior ajuda a criar a sensação de que o container está flutuando acima da borda da tela.

---

## CornerRadius

```text
CornerRadius=8
```

Define os cantos arredondados.

---

## Background

```text
Background=#CC111111
```

Cria o fundo escuro translúcido utilizado no layout.

---

## BorderThickness

```text
BorderThickness=1
```

Mantém uma borda extremamente fina.

---

## BorderBrush

```text
BorderBrush=#40FFFFFF
```

Cria uma borda branca com baixa opacidade.

---

## Padding

```text
Padding=2,0,2,0
```

Mantém o container compacto.

---

# 11. Container principal

A configuração do container principal utiliza o target:

```text
Taskbar.TaskbarFrame#TaskbarFrame > Grid#RootGrid
```

A aparência final utiliza:

```text
Margin=0,1,0,4
CornerRadius=8
BorderThickness=1
Background=#CC111111
BorderBrush=#40FFFFFF
Padding=2,0,2,0
```

A intenção é fazer o container principal conversar visualmente com o container da bandeja do sistema.

Os dois devem parecer partes da mesma interface.

---

# 12. Running Indicator

Os indicadores abaixo dos aplicativos abertos foram reduzidos para evitar que chamem atenção demais.

Target:

```text
Taskbar.TaskListLabeledButtonPanel@RunningIndicatorStates > Rectangle#RunningIndicator
```

Styles:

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

# 13. Comportamento dos indicadores

Aplicativo aberto em segundo plano:

```text
──────
 6 px
```

Aplicativo ativo:

```text
──────────
  10 px
```

A janela ativa recebe um indicador ligeiramente maior e mais evidente.

Isso mantém a informação funcional sem comprometer a estética minimalista.

---

# 14. Wi-Fi e volume

Wi-Fi e volume permanecem acessíveis diretamente na taskbar.

A ideia é aproximar os controles importantes dos aplicativos, criando uma experiência semelhante conceitualmente a:

```text
Dock + Control Area
```

Não é necessário substituir esses controles por gadgets do Rainmeter.

Os controles nativos do Windows já oferecem a funcionalidade necessária.

---

# 15. Ícones ocultos

O botão:

```text
^
```

é mantido.

Isso permite acessar aplicativos que precisam permanecer na bandeja sem poluir visualmente a taskbar principal.

Programas secundários podem permanecer dentro dessa área.

---

# 16. Relógio e data

O relógio e a data do Windows devem ser ocultados porque o ThalesHUD já possui:

```text
Clock\Clock.ini
```

Isso evita duplicação visual.

---

# 17. Indicador de idioma

O indicador de idioma / layout de teclado também é ocultado no layout original.

Exemplos:

```text
POR
ENG
PTB
```

Caso você utilize múltiplos layouts de teclado frequentemente e precise dessa informação, pode optar por mantê-lo.

Essa alteração é estética, não obrigatória.

---

# 18. Elementos opcionais

Dependendo da instalação do Windows, outros elementos podem aparecer na taskbar.

Exemplos:

- pesquisa;
- widgets;
- visualização de tarefas;
- Copilot;
- notificações adicionais;
- outros componentes do sistema.

Eles podem ser mantidos ou removidos conforme preferência.

O layout de referência prioriza uma barra extremamente compacta.

---

# 19. Cores

A estética da taskbar utiliza principalmente:

```text
Preto
Cinza
Branco
```

Os aplicativos permanecem com seus ícones originais.

Essa combinação cria contraste suficiente sem exigir icon packs personalizados.

---

# 20. Transparência

Os containers não utilizam preto completamente opaco.

O fundo:

```text
#CC111111
```

permite uma pequena integração visual com o wallpaper.

A transparência também ajuda a criar uma sensação menos pesada do que uma taskbar tradicional.

---

# 21. Bordas

A borda:

```text
#40FFFFFF
```

é propositalmente discreta.

Ela serve apenas para separar levemente o container do wallpaper.

Evite aumentar demais sua opacidade.

---

# 22. Espaço inferior

O valor:

```text
Margin=0,1,0,4
```

é importante para a aparência do dock.

Os quatro pixels inferiores criam o pequeno espaço visual entre o container e a borda da tela.

Sem isso, a barra pode voltar a parecer presa à parte inferior do monitor.

---

# 23. Wallpaper

O wallpaper oficial foi criado considerando a posição da taskbar.

Arquivo:

```text
assets\wallpapers\thaleshud-cosmic-01.png
```

Resolução:

```text
1920 × 1080
```

Proporção:

```text
16:9
```

O elemento principal permanece no centro enquanto as laterais possuem menor quantidade de detalhes.

---

# 24. Outras resoluções

O layout original foi desenvolvido em:

```text
1920 × 1080
```

Em outras resoluções pode ser necessário ajustar:

- posição;
- padding;
- tamanho do dock;
- espaçamento;
- wallpaper;
- posição dos módulos Rainmeter.

A configuração não depende obrigatoriamente de 1080p, mas essa é a resolução de referência da versão 1.0.

---

# 25. Após atualização do Windows

Modificações feitas pelo Windhawk dependem da estrutura interna da interface do Windows.

Uma atualização do Windows pode alterar elementos utilizados pelo Taskbar Styler.

Caso a taskbar apresente problemas depois de uma atualização:

1. abra o Windhawk;
2. verifique atualizações;
3. atualize o Windows 11 Taskbar Styler;
4. reinicie o Explorer;
5. confirme os Control Styles;
6. consulte `TROUBLESHOOTING.pt-BR.md`.

---

# 26. Recuperação

Caso alguma configuração deixe a taskbar inutilizável:

1. abra o Windhawk;
2. desative temporariamente o Windows 11 Taskbar Styler;
3. reinicie o Explorer, se necessário.

A taskbar deverá retornar ao comportamento padrão do Windows.

Depois corrija a configuração antes de ativar novamente o mod.

---

# 27. Configuração completa do Windhawk

Esta seção registra a configuração utilizada no desktop de referência do ThalesHUD v1.0.0.

Ela foi conferida diretamente na instalação funcional utilizada durante o desenvolvimento.

## Tema

No Windows 11 Taskbar Styler, selecione:

```text
DockLike
```

O tema DockLike fornece parte da estrutura necessária para transformar a taskbar em um dock centralizado.

Além do tema, os Control Styles abaixo fazem parte da configuração final.

---

## Control Style 1 — Estrutura do DockLike

Target:

```text
ScrollViewer > ScrollContentPresenter > Border > Grid
```

Style:

```text
ColumnDefinitions:=<ColumnDefinitionCollection><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="Auto"/><ColumnDefinition Width="*"/></ColumnDefinitionCollection>
```

Esse estilo cria quatro colunas na estrutura da taskbar:

```text
* | Auto | Auto | *
```

As colunas externas ocupam o espaço restante, enquanto as duas colunas centrais se ajustam ao conteúdo.

Em conjunto com os próximos Control Styles, isso permite manter o dock e a bandeja do sistema centralizados na tela.

> Este item faz parte da estrutura utilizada pelo tema DockLike e deve ser preservado para reproduzir o layout original do ThalesHUD.

---

## Control Style 2 — Taskbar

Target:

```text
Taskbar.TaskbarFrame
```

Style:

```text
Grid.Column=1
```

Esse ajuste posiciona a área principal da taskbar na coluna central criada pelo DockLike.

---

## Control Style 3 — System Tray

Target:

```text
SystemTray.SystemTrayFrame
```

Style:

```text
Grid.Column=1
```

Esse ajuste também posiciona a bandeja do sistema dentro da estrutura centralizada.

---

## Control Style 4 — Container principal

Target:

```text
Taskbar.TaskbarFrame#TaskbarFrame > Grid#RootGrid
```

Styles:

```text
Margin=0,1,0,4
CornerRadius=8
BorderThickness=1
Background=#CC111111
BorderBrush=#40FFFFFF
Padding=2,0,2,0
```

Esse é o container que envolve os aplicativos do dock.

---

## Control Style 5 — Container da bandeja

Target:

```text
Grid#SystemTrayFrameGrid
```

Styles:

```text
Margin=0,1,0,4
CornerRadius=8
Background=#CC111111
BorderThickness=1
BorderBrush=#40FFFFFF
Padding=2,0,2,0
```

Esse container envolve os controles do sistema, como:

```text
^
Wi-Fi
Volume
```

---

## Control Style 6 — Running Indicator

Target:

```text
Taskbar.TaskListLabeledButtonPanel@RunningIndicatorStates > Rectangle#RunningIndicator
```

Styles:

```text
Height=2
Width=6
Width@ActiveRunningIndicator=10
Fill=#BFFFFFFF
Fill@ActiveRunningIndicator=#FFFFFFFF
RadiusX=1
RadiusY=1
```

O indicador normal possui 6 px de largura.

A aplicação atualmente ativa utiliza 10 px.

---

# 28. Ordem recomendada de configuração

Para reproduzir o resultado original:

1. instale o Windows 11 Taskbar Styler;
2. abra `Configurações`;
3. selecione o tema `DockLike`;
4. salve a configuração;
5. confirme que os estilos estruturais do DockLike foram criados;
6. adicione os estilos personalizados do container principal;
7. adicione os estilos personalizados do System Tray;
8. adicione a personalização do Running Indicator;
9. salve novamente;
10. confira visualmente o resultado.

A configuração final deverá conter os seis Control Styles descritos neste documento.

> Não remova os Control Styles estruturais criados pelo DockLike. Eles fazem parte do posicionamento utilizado pelo layout.

---

# 29. Backup da configuração

O ThalesHUD documenta todos os Control Styles necessários para reconstruir a aparência da taskbar.

Como o Windows 11 Taskbar Styler e o próprio Windows podem mudar ao longo do tempo, recomenda-se conferir esta documentação ao reinstalar o sistema.

A configuração de referência da versão 1.0.0 utiliza:

```text
Theme: DockLike
Control Styles: 6
```

Os estilos foram documentados a partir de uma instalação funcional do ThalesHUD.

---

# 30. Filosofia

A personalização da taskbar segue a mesma regra do restante do ThalesHUD:

> Se uma solução simples já entrega um bom resultado, não adicionar complexidade apenas para buscar perfeição.

Por isso a versão 1.0 não utiliza:

- substituição completa da taskbar;
- dock externo;
- icon pack obrigatório;
- scripts permanentes para alterar ícones;
- ferramentas adicionais apenas para efeitos cosméticos.

Windhawk + Windows 11 Taskbar Styler são suficientes para atingir o objetivo visual da versão atual.

---

# 31. Documentação relacionada

Instalação:

[INSTALLATION.pt-BR.md](INSTALLATION.pt-BR.md)

Configuração:

[CONFIGURATION.pt-BR.md](CONFIGURATION.pt-BR.md)

Solução de problemas:

[TROUBLESHOOTING.pt-BR.md](TROUBLESHOOTING.pt-BR.md)

Página principal:

[README em Português](../README.pt-BR.md)

---

## ThalesHUD v1.0.0

Taskbar simples, compacta e funcional.