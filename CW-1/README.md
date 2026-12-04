# Курсовая работа на профессии "DevOps-инженер с нуля"

## Задача

Ключевая задача — разработать отказоустойчивую инфраструктуру для сайта, включающую мониторинг, сбор логов и резервное копирование основных данных. Инфраструктура должна размещаться в Yandex Cloud.

Примечание: в курсовой работе используется система мониторинга Prometheus. Вместо Prometheus вы можете использовать Zabbix. Задание для курсовой работы с использованием Zabbix находится по ссылке.

Перед началом работы над дипломным заданием изучите Инструкция по экономии облачных ресурсов.

## Инфраструктура

Для развёртки инфраструктуры используйте Terraform и Ansible.

Параметры виртуальной машины (ВМ) подбирайте по потребностям сервисов, которые будут на ней работать.

Ознакомьтесь со всеми пунктами из этой секции, не беритесь сразу выполнять задание, не дочитав до конца. Пункты взаимосвязаны и могут влиять друг на друга.

### Сайт

Создайте две ВМ в разных зонах, установите на них сервер nginx, если его там нет. ОС и содержимое ВМ должно быть идентичным, это будут наши веб-сервера.

Используйте набор статичных файлов для сайта. Можно переиспользовать сайт из домашнего задания.

Создайте Target Group, включите в неё две созданных ВМ.

Создайте Backend Group, настройте backends на target group, ранее созданную. Настройте healthcheck на корень (/) и порт 80, протокол HTTP.

Создайте HTTP router. Путь укажите — /, backend group — созданную ранее.

Создайте Application load balancer для распределения трафика на веб-сервера, созданные ранее. Укажите HTTP router, созданный ранее, задайте listener тип auto, порт 80.

Протестируйте сайт ``` curl -v <публичный IP балансера>:80 ```

#### Сайт - Решение

[Создаем две идентичные виртуальные машины в разных зонах ru-central1-a и ru-central1-d](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/terraform/web_servers.tf)
<img width="1442" height="358" alt="изображение" src="https://github.com/user-attachments/assets/296c670b-0e83-4c48-9838-23229f6fb4d0" />

[Настраиваем бастион с публичным ip-адресом](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/terraform/bastion.tf)
<img width="1442" height="400" alt="изображение" src="https://github.com/user-attachments/assets/8b102fd1-ece7-43c6-be5f-854d0162e06c" />

[С помощью ansible устанавливаем nginx на машины web-1 и web-2](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/ansible/install_nginx.yml)
<img width="1384" height="186" alt="изображение" src="https://github.com/user-attachments/assets/1230af85-e02b-4a55-ba96-644e8a8a80ba" />

[Добавляем index.html файл с помощью ansible на обе машины](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/ansible/deploy_site.yml)
<img width="1384" height="171" alt="изображение" src="https://github.com/user-attachments/assets/2f2cc6a0-1f45-4c2a-88ec-f6594d690068" />

[Создаем Target Group для наших серверов](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/terraform/alb_target_group.tf)
<img width="1419" height="498" alt="изображение" src="https://github.com/user-attachments/assets/35496430-4e69-4303-be96-545da71a3d52" />

[Создаем Backend Group](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/terraform/alb_backend_group.tf) 
<img width="1407" height="317" alt="изображение" src="https://github.com/user-attachments/assets/c3201758-bb88-4ae6-b5bc-cd51d045ad0b" />

[Создаем HTTP Router](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/terraform/alb_http_router.tf)
<img width="1407" height="317" alt="изображение" src="https://github.com/user-attachments/assets/d7754ec5-44ee-485e-9d20-1ddfa6f67192" />

[Создаем Load Balancer](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/terraform/alb_load_balancer.tf)
<img width="1407" height="441" alt="изображение" src="https://github.com/user-attachments/assets/c34e18c4-22d9-43e7-a97a-a2df216e5b40" />


### Мониторинг

Создайте ВМ, разверните на ней Prometheus. На каждую ВМ из веб-серверов установите Node Exporter и Nginx Log Exporter. Настройте Prometheus на сбор метрик с этих exporter.

Создайте ВМ, установите туда Grafana. Настройте её на взаимодействие с ранее развернутым Prometheus. Настройте дешборды с отображением метрик, минимальный набор — Utilization, Saturation, Errors для CPU, RAM, диски, сеть, http_response_count_total, http_response_size_bytes. Добавьте необходимые tresholds на соответствующие графики.

#### Мониторинг - решение

[Создаем Security Group для мониторинга](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/terraform/monitoring_security_groups.tf)
<img width="1407" height="122" alt="изображение" src="https://github.com/user-attachments/assets/75193135-3dca-4e3a-83c1-0629e8d0634f" />

[Разворачиваем две виртуальные машины для prometheus и grafana](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/terraform/monitoring_vms.tf)
<img width="1426" height="159" alt="изображение" src="https://github.com/user-attachments/assets/a55a14d7-6001-47ab-8ade-597eb81f98b4" />

[Устанавливаем prometheus с помощью ansible](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/ansible/install_prometheus.yml)
<img width="1351" height="126" alt="изображение" src="https://github.com/user-attachments/assets/c15e1f0d-97f8-44be-88cd-db83124d01a4" />

-[Создаем конфигурацию Prometheus](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/ansible/prometheus.yml)

-[Создаем плейбук для применения конфигурации](github.com/heeisboy/netology-devops-homework/blob/main/CW-1/ansible/configure_prometheus.yml)

[Скачиваем и устанавливаем Grafana с помощью ansible](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/ansible/install_grafana.yml)
<img width="1351" height="126" alt="изображение" src="https://github.com/user-attachments/assets/fe5d01e7-9e8e-4518-a803-cbc76884d43e" />

Grafana успешно поднята
<img width="1908" height="363" alt="изображение" src="https://github.com/user-attachments/assets/c16d95a9-4b68-4370-8939-a8de6b4a8f7d" />

Создаем графики в Grafana
<img width="1601" height="772" alt="изображение" src="https://github.com/user-attachments/assets/99aff06d-396f-4e26-84d3-800cf0621086" />
<img width="1601" height="349" alt="изображение" src="https://github.com/user-attachments/assets/c272e464-bb64-410f-9bab-f2e003040fb6" />



### Логи

Cоздайте ВМ, разверните на ней Elasticsearch. Установите filebeat в ВМ к веб-серверам, настройте на отправку access.log, error.log nginx в Elasticsearch.

Создайте ВМ, разверните на ней Kibana, сконфигурируйте соединение с Elasticsearch.

#### Логи - решение

[Создаем Security Group для elasticsearch и kibana](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/terraform/logging_security_groups.tf)
<img width="1372" height="146" alt="image" src="https://github.com/user-attachments/assets/5a2b5965-c505-46e4-beb3-84c84cacb7c6" />

[Создаем 2 ВМ под elasticsearch и kibana](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/terraform/logging_vms.tf)
<img width="1372" height="217" alt="image" src="https://github.com/user-attachments/assets/befa5ab2-290d-494d-ac2d-0fe9ca6412d3" />



### Сеть

Разверните один VPC. Сервера web, Prometheus, Elasticsearch поместите в приватные подсети. Сервера Grafana, Kibana, application load balancer определите в публичную подсеть.

Настройте Security Groups соответствующих сервисов на входящий трафик только к нужным портам.

Настройте ВМ с публичным адресом, в которой будет открыт только один порт — ssh. Настройте все security groups на разрешение входящего ssh из этой security group. Эта вм будет реализовывать концепцию bastion host. Потом можно будет подключаться по ssh ко всем хостам через этот хост.

#### Сеть - Решение

[Создаем VPC и подсети](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/terraform/network.tf)
<img width="1348" height="434" alt="изображение" src="https://github.com/user-attachments/assets/62dac26c-ce1f-4887-bc58-3fdb9902ab15" />

[Добавляем Security Groups](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/terraform/security_groups.tf) 
<img width="1348" height="474" alt="изображение" src="https://github.com/user-attachments/assets/05663c98-bb69-4ee6-89b3-76330a503394" />

[Настраиваем NAT и private routing](https://github.com/heeisboy/netology-devops-homework/blob/main/CW-1/terraform/nat.tf)
<img width="1116" height="299" alt="изображение" src="https://github.com/user-attachments/assets/dde60dcb-30b9-4b5f-9bbb-ba77d7d4f35c" />



### Резервное копирование

Создайте snapshot дисков всех ВМ. Ограничьте время жизни snaphot в неделю. Сами snaphot настройте на ежедневное копирование.
### Дополнительно

Не входит в минимальные требования.

    Для Prometheus можно реализовать альтернативный способ хранения данных — в базе данных PpostgreSQL. Используйте Yandex Managed Service for PostgreSQL. Разверните кластер из двух нод с автоматическим failover. Воспользуйтесь адаптером с https://github.com/CrunchyData/postgresql-prometheus-adapter для настройки отправки данных из Prometheus в новую БД.
    Вместо конкретных ВМ, которые входят в target group, можно создать Instance Group, для которой настройте следующие правила автоматического горизонтального масштабирования: минимальное количество ВМ на зону — 1, максимальный размер группы — 3.
    Можно добавить в Grafana оповещения с помощью Grafana alerts. Как вариант, можно также установить Alertmanager в ВМ к Prometheus, настроить оповещения через него.
    В Elasticsearch добавьте мониторинг логов самого себя, Kibana, Prometheus, Grafana через filebeat. Можно использовать logstash тоже.
    Воспользуйтесь Yandex Certificate Manager, выпустите сертификат для сайта, если есть доменное имя. Перенастройте работу балансера на HTTPS, при этом нацелен он будет на HTTP веб-серверов.

## Выполнение работы

На этом этапе вы непосредственно выполняете работу. При этом вы можете консультироваться с руководителем по поводу вопросов, требующих уточнения.

⚠️ В случае недоступности ресурсов Elastic для скачивания рекомендуется разворачивать сервисы с помощью docker контейнеров, основанных на официальных образах.

Важно: Ещё можно задавать вопросы по поводу того, как реализовать ту или иную функциональность. И руководитель определяет, правильно вы её реализовали или нет. Любые вопросы, которые не освещены в этом документе, стоит уточнять у руководителя. Если его требования и указания расходятся с указанными в этом документе, то приоритетны требования и указания руководителя.

## Критерии сдачи

    Инфраструктура отвечает минимальным требованиям, описанным в Задаче.
    Предоставлен доступ ко всем ресурсам, у которых предполагается веб-страница (сайт, Kibana, Grafanа).
    Для ресурсов, к которым предоставить доступ проблематично, предоставлены скриншоты, команды, stdout, stderr, подтверждающие работу ресурса.
    Работа оформлена в отдельном репозитории в GitHub или в Google Docs, разрешён доступ по ссылке.
    Код размещён в репозитории в GitHub.
    Работа оформлена так, чтобы были понятны ваши решения и компромиссы.
    Если использованы дополнительные репозитории, доступ к ним открыт.

## Как правильно задавать вопросы дипломному руководителю

Что поможет решить большинство частых проблем:

    Попробовать найти ответ сначала самостоятельно в интернете или в материалах курса и только после этого спрашивать у дипломного руководителя. Навык поиска ответов пригодится вам в профессиональной деятельности.
    Если вопросов больше одного, присылайте их в виде нумерованного списка. Так дипломному руководителю будет проще отвечать на каждый из них.
    При необходимости прикрепите к вопросу скриншоты и стрелочкой покажите, где не получается. Программу для этого можно скачать здесь.

Что может стать источником проблем:

    Вопросы вида «Ничего не работает. Не запускается. Всё сломалось». Дипломный руководитель не сможет ответить на такой вопрос без дополнительных уточнений. Цените своё время и время других.
    Откладывание выполнения дипломной работы на последний момент.
    Ожидание моментального ответа на свой вопрос. Дипломные руководители — работающие инженеры, которые занимаются, кроме преподавания, своими проектами. Их время ограничено, поэтому постарайтесь задавать правильные вопросы, чтобы получать быстрые ответы :)
