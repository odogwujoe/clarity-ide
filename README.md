# Clarity IDE - README

## Overview

Clarity IDE is a professional development environment built specifically for Clarity smart contracts on the Stacks blockchain. It brings modern IDE capabilities to contract development, making it faster and safer to build production-ready smart contracts.

## The Problem

Most blockchain developers work with basic text editors and command-line tools. You write code, deploy it, and hope it works. Errors show up late in the process, often after deployment. There's no real-time feedback, no intelligent suggestions, and debugging feels like guesswork. This slows down development and increases the risk of bugs making it to production.

## The Solution

Clarity IDE provides enterprise-grade development features designed specifically for Clarity:

- **Real-time validation** that catches errors as you type
- **Interactive debugging** with proper breakpoints and step-through execution
- **Contract simulation** so you can test before deploying
- **Intelligent code completion** that understands Clarity's unique patterns
- **Gas optimization** suggestions to keep costs down
- **Visual dependency mapping** to understand contract relationships
- **Template library** with battle-tested contract patterns
- **Editor integration** so you can work in your preferred environment

## Current Status

**Phase 1: Real-time Contract Validation** ✅

The first feature is live. The validator runs continuously in the background, analyzing your Clarity contracts and highlighting issues immediately. It tracks validation states on-chain, stores error details with line numbers and severity levels, and maintains a session history for debugging.

## Installation

### Prerequisites

- Node.js v18 or higher
- Clarinet 3.7.0
- Git

### Setup

```bash
# Clone the repository
git clone https://github.com/yourusername/clarity-ide.git
cd clarity-ide

# Install dependencies
npm install

# Verify Clarinet installation
clarinet --version

# Initialize project
clarinet check
```

## Usage

### Running the Validator

```bash
# Start the validation service
npm run dev

# In another terminal, run tests
clarinet test

# Check a specific contract
clarinet check contracts/validator.clar
```

### Using the Validator Contract

```clarity
;; Register a validation result
(contract-call? .validator register-validation 
  "my-contract" 
  true 
  u0)

;; Add an error for a contract
(contract-call? .validator add-contract-error
  "my-contract"
  u0
  u42
  u15
  "Type mismatch: expected uint, got bool"
  "error")

;; Get validation results
(contract-call? .validator get-validation-result "my-contract")

;; Get specific error details
(contract-call? .validator get-contract-error "my-contract" u0)
```

## Project Structure

```
clarity-ide/
├── contracts/
│   ├── validator.clar          # Real-time validation contract
│   └── tests/
│       └── validator_test.ts   # Contract tests
├── services/
│   └── validation-service.js   # Backend validation service
├── docs/
│   └── API.md                  # API documentation
├── Clarinet.toml               # Clarinet configuration
├── package.json
└── README.md
```

## Configuration

Edit `Clarinet.toml` to configure your project:

```toml
[project]
name = "clarity-ide"
authors = ["Your Name"]
description = "Professional IDE for Clarity smart contracts"
telemetry = false

[contracts.validator]
path = "contracts/validator.clar"
```

## Development Roadmap

### Phase 1: Foundation (Current)
- [x] Real-time contract validation
- [ ] Interactive debugging with breakpoints
- [ ] Contract simulation environments

### Phase 2: Intelligence
- [ ] Smart code completion
- [ ] Gas estimation and optimization
- [ ] Visual dependency graphs

### Phase 3: Integration
- [ ] Contract template library
- [ ] VS Code extension
- [ ] Team collaboration features

## Testing

```bash
# Run all tests
clarinet test

# Run with coverage
clarinet test --coverage

# Watch mode for development
clarinet test --watch
```

## Architecture

The validator works in three layers:

1. **On-chain Storage**: Stores validation results and errors in maps
2. **Validation Service**: Analyzes contracts and submits results
3. **IDE Integration**: Displays errors in real-time to developers

The contract maintains two primary data structures:
- `validation-results`: Tracks overall validation state per contract
- `contract-errors`: Stores individual errors with precise locations

## Contributing

This is competition code, but improvements are welcome:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

Keep PRs focused on one feature at a time. All code must pass tests before merging.

## License

MIT License - See LICENSE file for details

## Support

For issues or questions:
- Open an issue on GitHub
- Check the docs folder for detailed API documentation
- Review test files for usage examples

## Acknowledgments

Built with Clarinet 3.7.0 and designed for the Stacks blockchain ecosystem. Special thanks to the Clarity language team for building a verifiable smart contract language.
## Pull Request Description

This implementation adds the foundation for real-time contract validation by storing validation states and error details on-chain. Developers can now track which contracts have been validated, see error counts, and retrieve specific error locations with severity levels - all while maintaining a session history for debugging workflows.
