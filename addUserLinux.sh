arq="/home/victor/adicionarUsr"
senhapadrao="12345"

while read usuario
do
    if id "$usuario" &>/dev/null
    then
        echo"o usuario $usuario ja existe"
    else
        useradd -m "$usuario"
        echo"$usuario:$senhapadrao" | chpassdw
        passwd -e "$usuario"
        echo "usuario $usuario cirado com sucesso."
    fi
done < $arq