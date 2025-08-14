OurToken - ERC20 Token with Tests

This project demonstrates a simple ERC20 token implementation in Solidity, along with deployment and testing using Foundry.

Overview

Implements a basic ERC20 token named OurToken with an initial supply minted to the deployer.

Includes a deployment script using Foundry's scripting tools.

Contains Solidity tests to verify token balance, transfers, and allowance functionality.

Prerequisites

Foundry installed and configured.

Solidity compiler version 0.8.18 or later.

Getting Started

Clone the repository.

Run forge test to execute the test suite and verify the token's functionality.

Use the deployment script with Foundry to deploy the token to your preferred network or local node.

Testing

The test suite covers:

Initial token supply validation.

Transferring tokens to different addresses.

Approving allowances and transferring tokens on behalf of another address.

Deployment

Deploy the token by running the deployment script with Foundry’s forge script command and broadcasting the transaction.
