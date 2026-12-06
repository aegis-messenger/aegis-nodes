# Aegis node directory

Aegis clients use [nodes.json](https://raw.githubusercontent.com/aegis-messenger/aegis-nodes/main/nodes.json) to discover archive nodes for the `aegis-lab-1` test network. The client refreshes the directory every 15 minutes while running. It keeps manually configured nodes and the last successful download when GitHub is unreachable. The client checks network identity and chain headers before selecting a node.

## Подключить действующую ноду

Адрес ноды сети `aegis-lab-1` — **`https://203.18.98.57:8443`**. В Android 0.3.0 (сборка 9) откройте **Настройки → Узлы и Tor → Добавить узел**, введите адрес целиком и нажмите **Проверить узел**, затем **Сохранить**. Если там уже указан прежний HTTP-адрес этого сервера, замените его. Для звонков у обоих участников должен быть общий доступный узел.

`/info` возвращает сведения о сети, а `wss://203.18.98.57:8443/ws` обслуживает клиентские запросы, включая сигнализацию звонков.

## Add your node

Open a pull request adding your public HTTPS origin to the `nodes` array. Use a DNS hostname with a valid TLS certificate. A v3 onion service can use HTTP through Tor. Supply only the scheme, host and optional port. Keep private addresses, credentials and recovery words out of submissions. The directory accepts up to 12 distinct endpoints.

Before submitting, check that your node is reachable from outside your network and that its `/info` response reports `aegis-lab-1`. List HTTPS origins with a public IPv4 address and a trusted certificate for that IP in `httpsIpNodes`. Android build 9 ignores this optional field; it accepts these origins when entered manually. Operators with a public IPv4 HTTP origin can submit it in `manualNodes`. Clients from Android build 9 show these addresses for manual selection. Check that the node supports WebSocket upgrades at `/ws`, block version 2 and the call relay. You can still add a node directly under **Settings → Nodes and Tor**.

Pull requests validate HTTPS IPv4 entries and run the directory parsers from Android 0.3.0 build 9 against the proposed JSON. This check covers the document format and accepted addresses. Operators are responsible for keeping their endpoints reachable.
