################################################################################################################################
#                                                     IAM
################################################################################################################################

#IAM Role

resource "aws_iam_role" "website-monitoring-server-iam-role" {
  name = "website-monitoring-server-iam-role"
  description = "IAM Role for Website Monitoring Server"
  tags = {
    Name = "website-monitoring-server-iam-role"
  }
  assume_role_policy = <<EOF
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": "sts:AssumeRole",
            "Principal": {
                "Service": "ec2.amazonaws.com"
            }
        }
    ]
}
EOF  
}

#IAM Policy 

resource "aws_iam_policy" "website-monitoring-server-iam-policy" {
  name = "website-monitoring-server-iam-policy"
  description = "IAM policy for website monitoring server"
  tags = {
    Name = "website-monitoring-server-iam-policy"
  }
  policy = <<EOF
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Sid": "ReadCloudWatchLogMetrics",
            "Effect": "Allow",
            "Action": [
                "cloudwatch:GetMetricData",
                "cloudwatch:GetMetricStatistics",
                "cloudwatch:ListMetrics",
                "cloudwatch:DescribeAlarms",
                "cloudwatch:DescribeAlarmHistory"
            ],
            "Resource": "*"
        },
        {
            "Sid": "DiscoverEC2Instances",
            "Effect": "Allow",
            "Action": [
                "ec2:DescribeInstances",
                "ec2:DescribeInstances",
                "ec2:DescribeRegions",
                "ec2:DescribeTags",
                "ec2:DescribeVolumes"
            ],
            "Resource": "*"
        }
    ]
}  
EOF
}


#Associating Role with IAM Policy

resource "aws_iam_role_policy_attachment" "role-policy" {
  role = aws_iam_role.website-monitoring-server-iam-role.id
  policy_arn = aws_iam_policy.website-monitoring-server-iam-policy.arn
}

#IAM Instance Profile for associating it with EC2 instance

resource "aws_iam_instance_profile" "website-monitoring-server-instance-profile" {
  role = aws_iam_role.website-monitoring-server-iam-role.id
  name = "website-monitoring-server-instance-profile"
}