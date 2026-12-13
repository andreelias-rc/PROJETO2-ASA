# Projeto 02 - ASA

Projeto da disciplina de Administração de Sistemas Abertos (IFPB), utilizando Vagrant, Ansible, Docker e Nginx para implantação automática do WordPress em uma máquina virtual Debian 12.

## Arquivos

- `Vagrantfile`: cria e configura a máquina virtual.
- `playbook_ansible.yml`: instala o Docker e o Docker Compose v5 e inicializa a aplicação.
- `Dockerfile`: cria a imagem do Nginx com proxy TCP, ping e curl.
- `docker-compose.yml`: configura os containers, a rede e os volumes persistentes.

## Execução

Com Vagrant, VirtualBox e Ansible instalados, publique a imagem personalizada no Docker Hub e ajuste o campo `image` do serviço webproxy no `docker-compose.yml`.

Na pasta do projeto, execute:

```bash
vagrant up
```

Acesse o WordPress em: http://192.168.56.124:8080
