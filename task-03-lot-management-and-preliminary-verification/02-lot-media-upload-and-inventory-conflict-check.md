# Task 03.02 — Lot Media Upload & Inventory Conflict Check

**Priority:** `FR-LOT-02` = MVP (`Must`); `FR-LOT-07` = Advanced (`Should`)  
**SRS References:** `FR-LOT-02`, `FR-LOT-07`

## Objective and Scope
Attach validated crop photographs to lots (`FR-LOT-02`) and optionally prevent double-committing the same active farm inventory across multiple active lots (`FR-LOT-07`).

## Detailed Implementation Requirements
- **Crop Photographs (`FR-LOT-02` - Must):** Integrate the media upload pipeline (Task 01.04) to validate file type/size, store images, and link them to the lot for display on the lot details page.
- **Inventory Conflict Check (`FR-LOT-07` - Should):** When creating or updating a lot referencing available inventory, check if that active inventory is already committed to another active lot and return a warning or rejection per the inventory model.

## Relevant Components
- **Backend:** Lot media endpoints, inventory conflict validator.
- **Frontend:** Photo uploader on lot form, gallery on lot details page.
- **Database:** `crop_lots` media references / inventory link.

## Dependencies
- `task-01-foundation-and-architecture/04-file-storage-and-media-upload-pipeline.md`
- `task-03-lot-management-and-preliminary-verification/01-farmer-crop-lot-creation-and-management.md`

## Expected Outcome
Lots display verified crop photographs and optionally guard against double-committed inventory.

## Acceptance Criteria and Testing Requirements
- Valid images upload and render on the lot details page; invalid files are rejected.
- Committing already-allocated active inventory triggers a conflict warning/rejection (`FR-LOT-07`).
