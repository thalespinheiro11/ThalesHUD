# Configuração da Taskbar — ThalesHUD

🌐 Idiomas: [English](TASKBAR.md) | [Português](TASKBAR.pt-BR.md)

Este documento descreve a personalização da barra de tarefas utilizada no **ThalesHUD v1.1**.

O objetivo é transformar a taskbar padrão do Windows 11 em um dock compacto e centralizado, com os controles do sistema logo ao lado, mantendo as funcionalidades nativas do Windows.

Resultado de referência (desktop da v1.0):

![ThalesHUD Desktop](../assets/screenshots/thaleshud-desktop-v1.png)

---

# 1. Objetivo

A taskbar do ThalesHUD utiliza:

- aplicativos centralizados em um dock flutuante;
- bandeja do sistema logo ao lado do dock;
- menu de ícones ocultos (`^`);
- Wi-Fi;
- volume;
- relógio e data;
- indicador de idioma removido;
- ícones desnecessários da bandeja removidos;
- indicadores de aplicativos abertos mais discretos;
- fundo escuro translúcido;
- borda discreta;
- cantos arredondados.

A ideia não é substituir a barra de tarefas do Windows.

O Windows continua usando sua taskbar normal, enquanto o Windhawk modifica sua aparência.

---

# 2. Dependências

A personalização usa o **Windhawk** com dois mods:

```text
Windows 11 Taskbar Styler          (testado com 1.11.x)
Taskbar tray system icon tweaks    (testado com 1.3.x)
```

O ThalesHUD continua funcionando sem o Windhawk, mas a taskbar mantém a aparência padrão do Windows.

---

# 3. Configuração rápida

O repositório contém as configurações exportadas dos dois mods:

```text
windhawk\windows-11-taskbar-styler.reg
windhawk\taskbar-tray-system-icon-tweaks.reg
```

Para cada mod:

1. instale o mod no Windhawk;
2. **desative** o mod;
3. dê dois cliques no `.reg` correspondente e confirme (é preciso permissão de administrador);
4. ative o mod novamente.

O mod lê as configurações ao ser ativado, então importar com ele desativado garante uma aplicação limpa.

Os arquivos `.reg` contêm apenas as **configurações** dos mods. Eles não instalam os mods e não dependem de uma build específica.

---

# 4. Estrutura visual

```text
              ┌──────────────────────────────┐   ^  Wi-Fi  🔊  12:00
              │ APP APP APP APP APP APP APP  │      01/12/2026
              └──────────────────────────────┘
```

O dock de aplicativos fica centralizado.

A bandeja do sistema fica 6 px depois do dock, em vez de ficar no canto direito da tela.

---

# 5. Windows 11 Taskbar Styler

## Tema

```text
DockLike
```

## Click-through taskbar

```text
Ativado
```

Só o dock e a bandeja ficam clicáveis. As partes vazias da taskbar deixam o clique passar para o desktop.

## Style Constants

O visual do ThalesHUD é aplicado pelas **constantes do DockLike**, sem sobrescrever o layout do tema:

```text
DockBackground=<SolidColorBrush Color="#CC111111" />
DockTopGap=1
DockBottomGap=4
TrayGap=6
```

| Constante | Efeito |
| --- | --- |
| `DockBackground` | fundo escuro translúcido (`#CC111111`) |
| `DockTopGap` | 1 px de espaço acima do dock |
| `DockBottomGap` | 4 px entre o dock e a borda inferior da tela |
| `TrayGap` | distância entre o dock e a bandeja do sistema |

Constantes definidas nas configurações substituem as constantes do tema com o mesmo nome.

## Control Style 1 — Borda do dock

Target:

```text
Taskbar.TaskbarFrame > Grid#RootGrid > Taskbar.TaskbarBackground > Grid
```

Styles:

```text
CornerRadius=8
BorderThickness=1
BorderBrush=#40FFFFFF
```

Só aparência: cantos arredondados e uma borda branca semitransparente bem discreta.

## Control Style 2 — Indicador de execução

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

Um aplicativo aberto usa um indicador de 6 px. O aplicativo ativo usa um indicador de 10 px, mais opaco.

---

# 6. Por que a v1.1 mudou a configuração

O ThalesHUD v1.0.0 foi montado com o Windows 11 Taskbar Styler **1.8**. Ele usava seis Control Styles: uma grade de quatro colunas (`* | Auto | Auto | *`), `Grid.Column` para o dock e para a bandeja, e margens, padding e fundo em `Grid#RootGrid` e `Grid#SystemTrayFrameGrid`.

A partir do Taskbar Styler **1.11** (testado no Windows 11 25H2), o DockLike coloca a bandeja do sistema **dentro do frame da taskbar** e calcula a posição dela a partir das larguras e margens desse frame.

Qualquer Control Style que mude margem, padding, largura ou fundo desses elementos quebra esse cálculo, e a **bandeja inteira desaparece**: sem `^`, Wi-Fi, volume e relógio.

Regra da v1.1:

> Mude o visual só pelas constantes do DockLike e por estilos que afetem cor, borda e cantos. Não use `Margin`, `Padding`, `Width`, `Grid.Column` ou `ColumnDefinitions` no frame da taskbar nem na bandeja.

---

# 7. Taskbar tray system icon tweaks

Este mod escolhe quais ícones do sistema aparecem na bandeja.

| Opção | Valor |
| --- | --- |
| Hide volume icon | não |
| Hide network icon | não |
| Hide battery icon | sim |
| Grayscale battery icon | sim |
| Hide microphone icon | sim |
| Hide geolocation icon | sim |
| Hide studio effects icon | sim |
| Hide Recall icon | sim |
| Hide language bar | sim |
| Hide language supplementary icons | sim |
| Hide bell icon | always |
| Show desktop button width | 5 |

Se você troca de layout de teclado com frequência, mantenha o indicador de idioma visível.

---

# 8. Relógio e data

Desde a v1.1, o relógio e a data do Windows ficam visíveis na taskbar, ao lado do Wi-Fi e do volume.

O módulo `Clock\Clock.ini` continua disponível para o desktop. Carregue ou descarregue no Rainmeter conforme preferir.

Se o relógio não aparecer, verifique:

```text
Configurações > Hora e idioma > Data e hora > Mostrar hora e data na bandeja do sistema
```

---

# 9. Ícones ocultos

O botão `^` é mantido de propósito.

Ele dá acesso aos aplicativos que precisam ficar na bandeja sem poluir o dock.

---

# 10. Aplicativos fixados

Mantenha fixados no dock apenas os aplicativos usados com frequência.

Menos aplicativos fixados melhoram simetria, espaçamento e leitura.

Aplicativos administrativos e ocasionais podem ficar na Pesquisa do Windows ou no menu Iniciar.

---

# 11. Ícones dos aplicativos

O ThalesHUD mantém os ícones originais dos aplicativos.

Um pacote de ícones monocromáticos foi considerado, mas descartado, porque exigiria manutenção manual para cada novo aplicativo.

---

# 12. Resolução e wallpaper

O layout de referência foi desenvolvido em:

```text
1920 × 1080
```

O wallpaper oficial foi desenhado pensando na posição da taskbar:

```text
assets\wallpapers\thaleshud-cosmic-01.png
```

Outras resoluções podem exigir ajustes na posição dos módulos do Rainmeter.

---

# 13. Depois de uma atualização do Windows ou do Windhawk

As modificações do Windhawk dependem de estruturas internas da interface do Windows, que podem mudar com atualizações.

Se a taskbar ou a bandeja pararem de funcionar:

1. abra o Windhawk;
2. atualize o Windows 11 Taskbar Styler;
3. desative o mod, importe `windhawk\windows-11-taskbar-styler.reg` de novo e ative o mod;
4. se a bandeja continuar sumida, aplique a configuração de recuperação abaixo;
5. consulte o `TROUBLESHOOTING.pt-BR.md`.

---

# 14. Recuperação

```text
windhawk\recuperacao-docklike-puro.reg
```

Este arquivo aplica o tema DockLike sem estilos personalizados. É a configuração mais simples que mostra o dock e a bandeja.

Se nem isso funcionar, desative o Windows 11 Taskbar Styler no Windhawk. A taskbar volta ao comportamento padrão do Windows.

---

# 15. Resumo da configuração

```text
Windows 11 Taskbar Styler
│
├── Tema: DockLike
├── Click-through taskbar: ativado
│
├── Style Constants
│   ├── DockBackground = #CC111111
│   ├── DockTopGap     = 1
│   ├── DockBottomGap  = 4
│   └── TrayGap        = 6
│
└── Control Styles
    ├── 1. Borda do dock (CornerRadius 8, borda #40FFFFFF)
    └── 2. Indicador de execução (6 px / 10 px)

Taskbar tray system icon tweaks
│
├── Visíveis: ^, Wi-Fi, volume, relógio e data
└── Ocultos:  bateria, microfone, localização, efeitos de estúdio, Recall, idioma, sino
```

---

# 16. Documentação relacionada

Instalação: [INSTALLATION.pt-BR.md](INSTALLATION.pt-BR.md)

Configuração: [CONFIGURATION.pt-BR.md](CONFIGURATION.pt-BR.md)

Solução de problemas: [TROUBLESHOOTING.pt-BR.md](TROUBLESHOOTING.pt-BR.md)

Página principal: [README](../README.pt-BR.md)

---

## ThalesHUD v1.1

Simples, compacto e funcional.
