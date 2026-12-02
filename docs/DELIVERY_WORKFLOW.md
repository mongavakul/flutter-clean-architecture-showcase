# Delivery Workflow & Shipment Lifecycle

## Shipment Lifecycle State Machine

All transitions are validated in `lib/features/shipments/domain/rules/shipment_status_rules.dart`. Terminal states (`delivered`, `failed`, `cancelled`) cannot transition further.

```mermaid
stateDiagram-v2
  [*] --> Assigned
  Assigned --> Accepted: Accept Shipment
  Assigned --> Cancelled: Cancel

  Accepted --> PickedUp: Mark as Picked Up
  Accepted --> Failed: Report Issue
  Accepted --> Cancelled: Cancel

  PickedUp --> InTransit: Start Delivery
  PickedUp --> Failed: Report Issue

  InTransit --> OutForDelivery: Mark Out for Delivery
  InTransit --> Failed: Report Issue

  OutForDelivery --> Delivered: Complete Delivery + POD
  OutForDelivery --> Failed: Report Issue

  Delivered --> [*]
  Failed --> [*]
  Cancelled --> [*]
```

## Proof of Delivery (POD) Workflow

When a shipment is in `Out for Delivery`, tapping **Complete Delivery** opens `ProofOfDeliveryScreen` instead of transitioning immediately. `CompleteDeliveryUseCase` enforces:

1. Non-empty Customer Name.
2. Non-empty Receiver Full Name.
3. At least one recorded stroke in the `SignaturePad`.
4. Current shipment status equals `Out for Delivery`.

```mermaid
flowchart LR
  Start["Shipment: Out for Delivery"] --> OpenPOD["Open ProofOfDeliveryScreen"]
  OpenPOD --> FillDetails["Enter Receiver Name & Notes"]
  FillDetails --> Sign["Capture Recipient Signature"]
  Sign --> Photo["Attach Photo (Camera / Gallery / Sample - Optional)"]
  Photo --> Confirm["Confirmation Dialog"]
  Confirm --> Validate["CompleteDeliveryUseCase Validation"]
  Validate -->|Invalid| ShowError["Display ValidationFailure"]
  Validate -->|Valid| Persist["Drift Transaction: Save POD + Update Status to Delivered + Add Timeline Event"]
  Persist --> Done["Return to Details & Refresh Dashboard / History"]
```
