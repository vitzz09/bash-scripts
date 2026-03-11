arq="/home/victor/remove" #localizcao da lista de nomes para remoção

while IFS= read -r usuario
do
    if id "$usuario" &>/dev/null
    then    
        userdel -r "$usuario" 2>/dev/null
        echo "usuario $usuario removido"
    else    
        echo "usuario nao existe"
    fi
done < "$arquivo"