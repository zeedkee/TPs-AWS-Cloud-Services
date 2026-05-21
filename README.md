# Le Cafe - AWS Hands-On Labs with LocalStack

This repo contains my work on 6 AWS labs (Lab 00 through Lab 05) done entirely on a local VM using LocalStack to emulate AWS services. No real AWS account was used — everything runs in Docker.

## What's in here

Each folder is one lab. Inside you'll find:

- **log.txt** — the full terminal session: every command I ran, its output, and short notes where needed. This is the main deliverable for each lab.
- **Supporting files** — any JSON policies, HTML pages, shell scripts, or YAML templates that were created during the lab. These are the actual files I used, not just snippets from the log.

## Lab overview

| Folder | Topic | What I built |

| lab-00-discover-localstack | LocalStack setup | Installed LocalStack, configured AWS CLI, created first S3 bucket, IAM user, and SQS queue. Did the three challenges: versioned bucket, dead letter queue, IAM group. |

| lab-01-iam | IAM deep dive | Created users (alice, bob, charlie), groups (developers, operations), wrote custom JSON policies from scratch, built a service role with trust policy, simulated role assumption with STS. Challenges: explicit deny, condition keys, password policy. |

| lab-02-s3 | S3 and lifecycle | Three-bucket architecture (assets, website, logs). Enabled versioning, tested delete markers, wrote bucket policies, hosted a static website, set up lifecycle rules. Challenges: glacier transition, presigned URLs, cross-bucket replication script. |

| lab-03-ec2 | EC2 compute | Created key pair, designed security group with inbound rules, launched EC2 instance with IAM role attached via instance profile, tested instance lifecycle (stop/start/terminate). Challenges: tag filtering, multi-AZ deployment, security group self-reference for DB tier. |

| lab-04-sqs-sns | Messaging and events | Built a fan-out pipeline: SNS topic publishing to 3 SQS queues (inventory, loyalty, manager alerts). Set up subscription filter so manager only gets high-priority orders. Also created a FIFO queue for payments. Challenges: batch operations, visibility extension, email subscription. |

| lab-05-cloudformation | Infrastructure as Code | Wrote a single CloudFormation template (lecafe-stack.yaml) that deploys the entire Le Cafe stack from previous labs in one command. Used parameters, intrinsic functions (!Ref, !GetAtt, !Sub), outputs, and change sets. Challenges: FIFO queue addition via change set, conditional resource creation. |

## Environment

- Ubuntu 24.04 VM (VMware)
- Docker (LocalStack runs as a container)
- LocalStack CLI 2026.5.0 (free tier with auth token)
- AWS CLI installed via pipx
- awslocal wrapper installed via pipx
- Python 3.12

## How to reproduce

1. Install Docker, pipx, localstack, awscli, awscli-local
2. Set your LocalStack auth token: `export LOCALSTACK_AUTH_TOKEN="your-token"`
3. Start LocalStack: `localstack start -d`
4. Set the AWS profile: `aws configure --profile localstack` (use `test`/`test` as credentials)
5. Follow the commands in each lab's log.txt

Note: LocalStack is stateless by default — everything resets when the container stops. Each lab starts from a clean state.

## Files per lab

### lab-00
- log.txt

### lab-01
- log.txt
- policies/developer-s3-policy.json
- policies/operations-policy.json
- policies/trust-policy.json
- policies/app-role-policy.json
- policies/deny-delete-policy.json
- policies/developer-s3-policy-v2.json

### lab-02
- log.txt
- policies/assets-bucket-policy.json
- policies/website-bucket-policy.json
- policies/trust-policy.json
- website/index.html
- website/menu.html
- website/error.html
- lifecycle/logs-lifecycle.json
- lifecycle/logs-lifecycle-v2.json
- scripts/replicate.sh

### lab-03
- log.txt
- policies/trust-policy.json
- policies/app-role-policy.json
- scripts/userdata.sh

### lab-04
- log.txt

### lab-05
- log.txt
- lecafe-stack.yaml