## ADDED Requirements

### Requirement: Ephemeral range for test machines
When the data file declares `{EPHEMERAL_RANGE}`, the scan SHALL report its free octets with the same checks as a type's range and list the machines alive in it. The form SHALL offer those octets after the type's own, labelled as test machines to destroy when done, never preselected; the check SHALL accept them, and the plan and the handover SHALL say the machine is ephemeral and how to destroy it with its state.

#### Scenario: Desktop on an ephemeral octet
- **WHEN** the user picks a free octet of `{EPHEMERAL_RANGE}` for a desktop
- **THEN** the check accepts it, the machine is named `<prefix>-<octet>`, and the plan and handover say it is ephemeral and how to destroy it

#### Scenario: Octet outside both ranges
- **WHEN** the user types an octet that is in neither the type's range nor `{EPHEMERAL_RANGE}`
- **THEN** the check refuses it and names both ranges

#### Scenario: Forgotten test machine
- **WHEN** a machine still exists in `{EPHEMERAL_RANGE}`
- **THEN** the scan lists it with its name and node

#### Scenario: No ephemeral range declared
- **WHEN** the data file does not declare `{EPHEMERAL_RANGE}`
- **THEN** the form and the check offer and accept only the type's own range, as before

## MODIFIED Requirements

### Requirement: Non-secret settings in a plugin data file
Hosts or a cluster (its nodes, each node's local storage, the node and shared storage that hold the templates), hosts or nodes not recommended with a reason, memory headroom, the subnet, the guest id pattern, machine types (prefix, address range, templates per distribution, defaults, size choices, repository on the control plane), an optional ephemeral range shared by every type, and regions (locale, time zone, keyboard) SHALL live in a data file of the plugin, with no secret in it.

#### Scenario: New machine type
- **WHEN** an instance adds a machine type
- **THEN** it adds an entry to the data file and the scan reports that type's free addresses

#### Scenario: Cluster instead of standalone hosts
- **WHEN** the data file declares a cluster with its nodes
- **THEN** the scan and the form work on those nodes and no host list is needed

### Requirement: Naming canon
Each machine SHALL be named `<prefix>-<octet>`, with address `<subnet>.<octet>` and guest id built from the octet by `{GUEST_ID_PATTERN}`, the octet taken from the range of its type or from `{EPHEMERAL_RANGE}`.

#### Scenario: Desktop on octet 193
- **WHEN** the pattern is the octet itself and a desktop with prefix `<prefix>` gets octet `193`
- **THEN** its hostname is `<prefix>-193`, its guest id `193` and its address `<subnet>.193`

#### Scenario: Guest id in a reserved series
- **WHEN** the pattern is a series prefix `<n>` followed by the octet in three digits, and a machine gets octet `51`
- **THEN** its guest id is `<n>051`
