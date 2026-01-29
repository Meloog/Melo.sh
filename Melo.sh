pkg install android-tools -y && adb kill-server && rm -rf MeloSS.sh && cat << 'EOF' > MeloSS.sh
#!/data/data/com.termux/files/usr/bin/bash

V='\033[1;31m'; G='\033[1;32m'; C='\033[1;36m'; Y='\033[1;33m'; F='\033[0m'

definir_jogo() {
    echo -e "\n${C}[#] Selecione o Jogo: [1] Normal | [2] MAX${F}"
    read -p " Opção: " esc
    [ "$esc" == "2" ] && PKG="com.dts.freefiremax" || PKG="com.dts.freefireth"
    DIR="/sdcard/Android/data/$PKG/files"
}

conclusao() {
    status=$1; motivo=$2; explicacao=$3
    echo -e "\n${Y}--------------------------------------------------"
    echo -e "${C}[#] CONCLUSÃO DA ANÁLISE:${F}"
    if [ "$status" == "wo" ]; then
        echo -e "${V}>>> VEREDITO: APLIQUE O WO!${F}"
        echo -e "${V}>>> MOTIVO: $motivo${F}"
        echo -e "${Y}>>> O QUE É ISSO? ${F}$explicacao"
    elif [ "$status" == "alerta" ]; then
        echo -e "${Y}>>> VEREDITO: SUSPEITO / OTIMIZAÇÃO${F}"
        echo -e "${F}Nota: $motivo"
    else
        echo -e "${G}>>> VEREDITO: LIMPO (Nenhum rastro encontrado)${F}"
    fi
    echo -e "--------------------------------------------------"
    echo -e "${C}          MELO LIMPANDO O CENÁRIO${F}"
    echo -e "--------------------------------------------------"
}

while true; do
    clear
    echo -e "${V}  __  __ ______ _      ____   _____ _____ "
    echo " |  \/  |  ____| |    / __ \ / ____/ ____|"
    echo " | \  / | |__  | |   | |  | | (___| (___  "
    echo " | |\/| |  __| | |   | |  | |\___ \___ \ "
    echo " | |  | | |____| |___| |__| |____) |___) |"
    echo -e " |_|  |_|______|______\____/|_____/_____/ ${F}"
    echo -e "${C}       { Coded By: Melo SS | Hunter Edition }${F}"
    echo "--------------------------------------------------"
    echo -e "${G} [0] Conectar ADB${F} | ${Y} [1] Replays${F}"
    echo -e "${Y} [2] Hacks Jogo${F} | ${Y} [3] Scanner Global${F}"
    echo -e "${C} [4] Caçador de Apps${F} | ${V} [5] Antiburla Ultra${F}"
    echo -e "${V} [S] Sair do Script${F}"
    echo "--------------------------------------------------"
    read -p " [#] Escolha: " opc

    case $opc in
        0) 
            adb kill-server && adb start-server
            echo -e "${C}[#] PASSO 1: PAREAMENTO${F}"
            read -p "Digite a Porta de Pareamento: " p1
            read -p "Digite o Código de 6 dígitos: " c
            adb pair 10.0.0.42:$p1 $c
            echo -e "\n${G}[V] PAREAMENTO CONCLUÍDO!${F}"
            echo -e "${Y}>>> APERTE ENTER PARA CONTINUAR E CONECTAR...${F}"
            read 
            
            echo -e "${C}[#] PASSO 2: CONEXÃO FINAL${F}"
            read -p "Digite a Porta de Conexão: " p2
            adb connect 10.0.0.42:$p2
            adb shell pm grant com.termux android.permission.DUMP 2>/dev/null
            echo -e "${G}[V] CELULAR CONECTADO COM SUCESSO!${F}"
            read -p "Aperte Enter para ir ao Menu..." ;;
            
        1) definir_jogo; R=$(adb shell "ls $DIR/ImageCache/Replays/ 2>/dev/null")
           if echo "$R" | grep -qE "^[^202]|_rep"; then conclusao "wo" "Passador de Replay" "O jogador substituiu o arquivo original por um vídeo de outra partida para esconder o uso de hack."; else conclusao "limpo"; fi; read -p ".." ;;
        2) definir_jogo; H=$(adb shell "find $DIR -name '*.lua' -o -name '*.so' 2>/dev/null | grep -iE 'hologram|wallhack|bypass|chams|xit|mod'")
           [ ! -z "$H" ] && conclusao "wo" "Scripts Externos (.lua/.so)" "Arquivos modificados injetados dentro da pasta do jogo para ativar funções como atravessar paredes ou auto-aim." || conclusao "limpo"; read -p ".." ;;
        3) T="ffh4x|Painel|Regedit|auxilio|headtrick|holograma|bypass"
           G_S=$(adb shell "ls -R /sdcard/ 2>/dev/null | grep -iE '$T'")
           [ ! -z "$G_S" ] && conclusao "wo" "Rastros de Injetores" "Foram encontrados nomes de instaladores de hacks conhecidos no armazenamento do celular." || conclusao "limpo"; read -p ".." ;;
        4) S=$(adb shell "pm list packages -3" | cut -d':' -f2); f=0
           for p in $S; do if adb shell "dumpsys package $p" | grep -q "SYSTEM_ALERT_WINDOW"; then f=1; fi; done
           [ $f -eq 1 ] && conclusao "alerta" "App com Janela Flutuante" "Existem apps ativos que podem criar menus por cima do jogo. Se não for app de banco ou rede social, é suspeito." || conclusao "limpo"; read -p ".." ;;
        5) echo -e "${C}[+] Verificando Segurança e Uptime...${F}"
           UP=$(adb shell uptime); echo -e "${Y}[*] Atividade:${F} $UP"
           M=$(adb shell "cat /proc/mounts | grep -iE 'ksu|apatch|magisk|overlay|mirror'")
           if [ ! -z "$M" ]; then 
                conclusao "wo" "Root profundo (KernelSU/APatch/Magisk)" "O celular possui uma modificação na raiz do sistema que permite esconder hacks de qualquer scanner comum."
           else 
                conclusao "alerta" "Sistema modificado ou ADB ativo" "O sistema possui permissões especiais ativas (Depuração USB). Se o uptime for baixo, ele pode ter reiniciado para limpar rastros."
           fi; read -p ".." ;;
        s|S) exit ;;
    esac
done
EOF
chmod +x MeloSS.sh; ./MeloSS.sh
