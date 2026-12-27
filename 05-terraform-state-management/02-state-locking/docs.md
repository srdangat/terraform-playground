# Terraform State Locking

## 1. What is State Locking?

- State locking prevents multiple Terraform operations from modifying the same state file simultaneously.
- When multiple team members run `terraform apply` at the same time, concurrent changes can cause state inconsistencies.
- State locking helps prevent state file corruption and unexpected infrastructure changes.
- Terraform automatically manages state locking when the backend supports it.

## 2. Process of State Locking

1. Before performing an operation that requires a state lock, Terraform attempts to acquire a lock.
2. If the lock is successfully acquired, Terraform proceeds with the operation.
3. While the lock is held, other operations requiring the same lock cannot proceed.
4. Once the operation is complete, Terraform releases the lock.
5. Other Terraform processes can then acquire the lock and continue.

## 3. State Locking in Local Backend

- When using the local backend, Terraform uses a lock file to prevent concurrent operations.
- The lock file is created during the locking process.
- It prevents multiple Terraform processes from modifying the same state simultaneously.
- Terraform automatically releases the lock after the operation completes.

## 4. State Locking Process

1. **Start:** User runs `terraform apply`.
2. **Request State Lock:** Terraform requests a state lock from the backend.
3. **Locking State:** Backend locks the state file.
4. **Lock Acquired:** Backend confirms that the lock has been acquired.
5. **Update State:** Terraform performs the operation and updates the state.
6. **Updating State:** Backend updates the state file.
7. **Release Lock:** Terraform releases the state lock after completing the operation.
8. **Unlocked:** Backend releases the lock.
9. **Operation Complete:** Terraform informs the user that the operation is complete.

## 5. State Locking Flow Diagram

```mermaid
sequenceDiagram
    actor User
    participant Terraform
    participant Backend

    Note left of User: 🚀 Start
    User->>Terraform: terraform apply
    Terraform->>Backend: Request state lock
    Note right of Backend: 🔒 Locking state
    Backend-->>Terraform: Lock acquired
    Terraform->>Backend: Update state
    Note right of Backend: 🔄 Updating state
    Terraform->>Backend: Release lock
    Note right of Backend: 🔓 Unlocked
    Terraform-->>User: Operation complete
    Note left of User: 🎉 Done!
```