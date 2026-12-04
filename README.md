# Лаборатория zVirt

Лабораторный стенд с двумя Hosted Engine. Terraform создаёт виртуальные машины, диски и сетевые ресурсы. Ansible настраивает NFS и статический маршрут.

## Terraform

| Каталог                               | Hosted Engine | Что создаёт                             |
| ------------------------------------- | ------------- | --------------------------------------- |
| [`terraform-he-01`](terraform-he-01/) | `yar-he-01`   | Три ВМ, две подсети и SDN-маршрутизатор |
| [`terraform-he-02`](terraform-he-02/) | `yar-he-02`   | Одну ВМ и диск на 30 ГиБ                |

## Ansible

- [`nfs_conf.yml`](ansible/playbooks/nfs_conf.yml) публикует `/nfs_backup` по NFS на `zvirtNode02`( можно адаптировать)
- [`static_routes.yml`](ansible/playbooks/static_routes.yml) добавляет на `zvirtNodeHE02` маршрут к `172.16.44.0/24` через `172.16.33.48`.
