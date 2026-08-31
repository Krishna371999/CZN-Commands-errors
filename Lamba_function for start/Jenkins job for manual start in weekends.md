1.Jenkins is running on AWS Account A.
Lambda + EC2 are in AWS Account B.
You want Jenkins to manually start EC2 when needed.

ARCHITECTURE:
Jenkins (Account A)
        ↓ AssumeRole
IAM Role (Account B)
        ↓
Lambda (Account B)
        ↓
Start EC2


Steps:
Step1:
STEP 1: Create IAM Role in Account B (Lambda Account)
Trust Policy (VERY IMPORTANT)

Create an IAM role in Account B with this trust relationship:

{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::<ACCOUNT_A_ID>:root"
      },
      "Action": "sts:AssumeRole"
    }
  ]
}
👉 Replace <ACCOUNT_A_ID> with Jenkins account ID

Permissions Policy (Attach to Role):
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "lambda:InvokeFunction"
      ],
      "Resource": "arn:aws:lambda:us-east-1:<ACCOUNT_B_ID>:function:ec2-start-stop"
    }
  ]
}

STEP 2: Jenkins IAM Role (Account A)

The EC2 instance where Jenkins runs must have permission to assume the role.

Attach this policy to Jenkins EC2 role:

{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": "sts:AssumeRole",
      "Resource": "arn:aws:iam::<ACCOUNT_B_ID>:role/Jenkins-Invoke-Lambda"
    }
  ]
}