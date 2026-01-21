;; Real-time Contract Validator
;; Tracks validation states and provides error reporting for contracts

(define-constant ERR-UNAUTHORIZED (err u100))
(define-constant ERR-INVALID-CONTRACT (err u101))
(define-constant ERR-VALIDATION-FAILED (err u102))

(define-map validation-results
  { contract-id: (string-ascii 128) }
  {
    is-valid: bool,
    error-count: uint,
    last-validated: uint,
    validator: principal
  }
)

(define-map contract-errors
  { contract-id: (string-ascii 128), error-index: uint }
  {
    line: uint,
    column: uint,
    message: (string-ascii 256),
    severity: (string-ascii 20)
  }
)

(define-data-var validation-session-id uint u0)

(define-read-only (get-validation-result (contract-id (string-ascii 128)))
  (map-get? validation-results { contract-id: contract-id })
)

(define-read-only (get-contract-error (contract-id (string-ascii 128)) (error-index uint))
  (map-get? contract-errors { contract-id: contract-id, error-index: error-index })
)

(define-public (register-validation 
  (contract-id (string-ascii 128))
  (is-valid bool)
  (error-count uint))
  (begin
    (map-set validation-results
      { contract-id: contract-id }
      {
        is-valid: is-valid,
        error-count: error-count,
        last-validated: stacks-block-height,
        validator: tx-sender
      }
    )
    (var-set validation-session-id (+ (var-get validation-session-id) u1))
    (ok true)
  )
)

(define-public (add-contract-error
  (contract-id (string-ascii 128))
  (error-index uint)
  (line uint)
  (column uint)
  (message (string-ascii 256))
  (severity (string-ascii 20)))
  (begin
    (map-set contract-errors
      { contract-id: contract-id, error-index: error-index }
      {
        line: line,
        column: column,
        message: message,
        severity: severity
      }
    )
    (ok true)
  )
)

(define-public (clear-validation-errors (contract-id (string-ascii 128)))
  (begin
    (map-delete validation-results { contract-id: contract-id })
    (ok true)
  )
)

(define-read-only (get-session-id)
  (ok (var-get validation-session-id))
)