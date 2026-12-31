# Spec Delta

## ADDED Requirements

### Requirement: Fixed sections in the request description
The description `/git:mr` writes SHALL carry five brief sections, in this order and with fixed titles in the changelog's language, never mixed: what it does and why, with the reason always stated; the changes; what happens on merge; the validation; and the risk with the way to revert. A section with nothing to say SHALL keep its title and one line saying so.

#### Scenario: What the merge sets off
- **WHEN** merging the request runs a job, interrupts a service, leaves work pending or asks something of whoever merges
- **THEN** the section about the merge says each of them

#### Scenario: Nothing happens on merge
- **WHEN** merging the request runs nothing, interrupts nothing and leaves nothing pending
- **THEN** the section about the merge says so in one line, and is not dropped

#### Scenario: Something was not tested
- **WHEN** part of the change could not be tested before merging
- **THEN** the validation section names it apart from the checks that ran

#### Scenario: Changelog in a regional language
- **WHEN** the repository keeps its changelog in `{REGION_LANGUAGE}`
- **THEN** the five section titles and the description are in that language, and the request title stays in international English (UK)

#### Scenario: Throwaway draft
- **WHEN** a draft request is opened only to try something and will be closed without merging
- **THEN** it may go without the sections

## MODIFIED Requirements

### Requirement: Request content from real changes
The request title SHALL be in international English (UK): the commit subject, or one Conventional Commits subject summing up several. The description SHALL be in the changelog's language, in the fixed sections of the request description, with the changes traceable to commits or changelog, and only validation that really ran.

#### Scenario: No tests were run
- **WHEN** the branch was not tested
- **THEN** the description does not claim any test
