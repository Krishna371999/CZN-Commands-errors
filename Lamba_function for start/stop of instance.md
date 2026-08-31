#Auto start/stop of the instance using Lambda Function.
Step1:
Login in to AWS console--->GO to instance take Instance ID.

Step2:
#Create IAM role for LAMBDA:
Open IAM roles-->craete role-->select trust entity-->Aws service-->lambda-->Next-->Attach permission-->AmazonEC2FullAccess-->Role name(lambda-ec2-start-stop-role)-->create role.

Step3:
#Create Lambda function:
open lambda-->create function-->Choose Author from scratch-->Function name(ec2-start-stop)-->Runtime(Python 3.10)-->Execution role-->Choose Use existing role(Select: lambda-ec2-start-stop-role)-->create function.

Step4:
#Add Lambda Code:
Add code here and then click deploy.

Step5:
Test Lambda manually:
▶️ Test START

Click Test

Create new test event

Name: start-test

JSON:

{
  "action": "start"
}


Click Test

Your EC2 should start.

⏹️ Test STOP

Create another test:

{
  "action": "stop"
}


Step6:
STEP-BY-STEP: EventBridge Schedule (START)
1️⃣ Create Schedule

Go to:
EventBridge → Schedules → Create schedule

2️⃣ Define Schedule Info
Schedule pattern

✅ A fine-grained schedule that runs at a specific time

Schedule type

✅ Cron expression

3️⃣ Fill Cron Fields EXACTLY Like This
Field	Value
Minutes	30
Hours	2
Day of month	?
Month	*
Day of week	MON
Year	*

AWS will show:

cron(30 2 ? * MON *)


✅ Meaning: Every Monday at 02:30 UTC = 8:00 AM IST

4️⃣ Time Zone

Leave as UTC

Click Next

STEP-BY-STEP: Target Configuration
Target

Service: Lambda

Function: ec2-start-stop

Input to Target (VERY IMPORTANT)

Select:
👉 Constant (JSON text)

Paste:

{
  "action": "start"
}

Permissions

Select:
👉 Use execution role (recommended)

Tags

Optional → you can skip

✅ Final Review Checklist

Before clicking Create schedule, confirm:

Cron:

cron(30 2 ? * MON *)


Input to target:

{ "action": "start" }


Status: Enableds
