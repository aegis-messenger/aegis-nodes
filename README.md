# Aegis node directory

Aegis clients use [nodes.json](https://raw.githubusercontent.com/aegis-messenger/aegis-nodes/main/nodes.json) to discover archive nodes for the `aegis-lab-1` test network. The client refreshes the directory every 15 minutes while running. It keeps manually configured nodes and the last successful download when GitHub is unreachable. The client checks network identity and chain headers before selecting a node.

## Подключить действующую ноду

В Android 0.3.0, сборка 9, откройте **Настройки → Узлы и Tor**, обновите каталог, нажмите **Добавить узел** рядом с `http://203.18.98.57:8787` и сохраните настройки. В более ранних сборках тот же адрес можно ввести в список ручных узлов. Для звонков обоим участникам нужен общий доступный узел. Поле `manualNodes` содержит адреса для явного выбора пользователем. Они используют HTTP, поэтому соединение с оператором работает без TLS. Клиент проверяет подписи и цепочку архива.

## Add your node

Open a pull request adding your public HTTPS origin to the `nodes` array. Use a DNS hostname with a valid TLS certificate. A v3 onion service can use HTTP through Tor. Supply only the scheme, host and optional port. Keep private addresses, credentials and recovery words out of submissions. The directory accepts up to 12 distinct endpoints.

Before submitting, check that your node is reachable from outside your network and that its `/info` response reports `aegis-lab-1`. An empty `nodes` array means that no endpoint is listed for automatic connection. Operators with a public IPv4 HTTP origin can submit it in `manualNodes`. Clients from Android build 9 show these addresses for manual selection. Check that the node supports WebSocket upgrades at `/ws`, block version 2 and the call relay. You can still add a node directly under **Settings → Nodes and Tor**.

Pull requests run the directory parsers from Android 0.3.0 build 9 against the proposed JSON. This check covers the document format and accepted addresses. Operators are responsible for keeping their endpoints reachable.
