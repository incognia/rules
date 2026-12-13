# Tasks

## 1. provision plugin

- [ ] 1.1 Add `{EPHEMERAL_RANGE}` to the data file, optional, shared by every machine type
- [ ] 1.2 Scan its free octets with the same checks as a type's range (the infrastructure repository's helper when there is one), and list the machines alive in it
- [ ] 1.3 Offer its free octets in the form after the type's own, labelled as ephemeral and never preselected; accept them in the check
- [ ] 1.4 Say in the plan and the handover that the machine is ephemeral and how to destroy it with its state
- [ ] 1.5 Tests: octet in the type's range, octet in the ephemeral range, octet in neither, no ephemeral range declared, machines alive in it listed by the scan
- [ ] 1.6 Document the range in the plugin README and its translations
- [ ] 1.7 Once an instance has planned an ephemeral machine, fold these requirements into the `bootstrap-skill-marketplace` delta and the main `plugin-provision` spec of the origin, and archive this change
