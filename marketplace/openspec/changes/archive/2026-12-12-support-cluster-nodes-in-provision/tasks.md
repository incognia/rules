# Tasks

## 1. Data file

- [x] 1.1 Describe the cluster in the plugin's data file: nodes with their local storage, the template node, the shared template storage, the guest id pattern and the nodes not recommended with a reason
- [x] 1.2 Keep standalone hosts possible: the scan and the form read whichever the data file declares

## 2. Scan

- [x] 2.1 Read capacity, storage and guests per node from the cluster API in one read-only call through the control plane
- [x] 2.2 Take guest ids from the whole cluster, other teams' guests included
- [x] 2.3 Take free addresses from the infrastructure repository's helper when it exists; keep the plugin's ARP check otherwise
- [x] 2.4 Report a node that does not answer as an incomplete scan (exit `3`)

## 3. Form and creation

- [x] 3.1 Offer nodes instead of hosts, with the not-recommended ones flagged, last and never preselected
- [x] 3.2 Offer the template when it exists on the template node, for every node
- [x] 3.3 Check sizes against the chosen node's local storage and free memory
- [x] 3.4 Pass the cluster and the node to the infrastructure repository's declaration script

## 4. Verification

- [x] 4.1 Scan and plan a machine on a node other than the template node; the plan creates one machine and changes nothing else
- [x] 4.2 Update the plugin README and version
- [x] 4.3 Once proven in an instance, fold these requirements into the `bootstrap-skill-marketplace` delta and the main `plugin-provision` spec of the origin, and archive this change
