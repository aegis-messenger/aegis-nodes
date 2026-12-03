# Aegis node directory

Aegis clients use [nodes.json](https://raw.githubusercontent.com/dr-lexus-dr/aegis-nodes/main/nodes.json) to discover archive nodes for the `aegis-lab-1` test network. The client refreshes the directory every 15 minutes while running. It keeps manually configured nodes and the last successful download when GitHub is unreachable. The client checks network identity and chain headers before selecting a node.

## Add your node

Open a pull request adding your public HTTPS origin to the `nodes` array. Use a DNS hostname with a valid TLS certificate. A v3 onion service can use HTTP through Tor. Supply only the scheme, host and optional port. Keep private addresses, credentials and recovery words out of submissions. The directory accepts up to 12 distinct endpoints.

Before submitting, check that your node is reachable from outside your network and that its `/info` response reports `aegis-lab-1`. An empty list means no public operator has submitted an endpoint yet. You can still add a node directly under **Settings → Nodes and Tor**.
